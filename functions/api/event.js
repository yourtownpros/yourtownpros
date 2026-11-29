// POST /api/event
// Item 115 conversion tracking, server side. Nov 28, 2026.
//
// Records one anonymous conversion event per call (a tap on call, website,
// directions, a quote submit, or the start of a Featured checkout) into the
// D1 conversion_events table, so listing performance can be reported as
// counts per listing and per event type.
//
// This route is deliberately lighter than the /api/submit routes:
// - No auth and no Turnstile. It is fired by navigator.sendBeacon and by
//   plain fetch keepalive calls, neither of which can complete a Turnstile
//   check or carry a session flow.
// - No PII is stored. The row holds only the event name, the listing path,
//   the same-origin page path, a hashed IP, a truncated user agent, and the
//   server timestamp. The raw IP is never stored (see buildAuditFields in
//   _lib.js, shared with the claim route).
// - Server time is authoritative. A client-sent ts field is accepted and
//   ignored for storage, so a wrong device clock cannot skew the counts.
//
// sendBeacon with a Blob typed application/json arrives as an ordinary POST
// with a JSON body, so the parsing below covers both send paths.

import {
  COPY,
  buildAuditFields,
  cleanString,
  jsonFail,
  jsonOk
} from "./_lib.js";

// The only event names this route records. Anything else is refused, so the
// table can never fill with arbitrary client-invented strings.
const ALLOWED_EVENTS = [
  "call_click",
  "website_click",
  "directions_click",
  "quote_submit",
  "featured_checkout_start"
];

// A listing path is a plain same-origin path: letters, digits, hyphen,
// underscore, slash, and dot only. The ".." check below runs on top of this,
// so a dot is fine inside a slug but a parent traversal is not.
const LISTING_PATH_RE = /^[A-Za-z0-9\-_\/\.]*$/;
const LISTING_PATH_MAX = 500;
const CLIENT_TS_MAX = 40;

export async function onRequestPost(context) {
  return handleEvent(context);
}

// Any method other than POST is refused with a JSON 405. POST is handled by
// onRequestPost above; Pages dispatches it there first.
export async function onRequest(context) {
  if (context.request.method === "POST") return handleEvent(context);
  return jsonFail(405, "method_not_allowed", "This address only accepts a submitted event.");
}

async function handleEvent(context) {
  const request = context.request;
  const env = context.env;

  // JSON body only, same as the submit routes.
  let body = null;
  try {
    body = await request.json();
  } catch (e) {
    return jsonFail(400, "bad_json", COPY.generic);
  }
  if (!body || typeof body !== "object") {
    return jsonFail(400, "bad_json", COPY.generic);
  }

  // Event name: exactly one of the allowed set.
  const event = cleanString(body.event);
  if (ALLOWED_EVENTS.indexOf(event) === -1) {
    return jsonFail(400, "invalid_event", "That event is not one we record.");
  }

  // Listing path: required, same-origin, capped, no traversal.
  const listingPath = cleanString(body.listing_path);
  if (
    !listingPath ||
    listingPath.length > LISTING_PATH_MAX ||
    listingPath.charAt(0) !== "/" ||
    listingPath.charAt(1) === "/" ||
    listingPath.indexOf("..") !== -1 ||
    !LISTING_PATH_RE.test(listingPath)
  ) {
    return jsonFail(400, "invalid_listing_path", "That listing path does not look right.");
  }

  // Optional client timestamp: when present it must be a short string. It is
  // validated only so malformed payloads fail loudly in development; the
  // stored created_at below always comes from the server clock.
  if (body.ts !== undefined && body.ts !== null) {
    if (typeof body.ts !== "string" || body.ts.length > CLIENT_TS_MAX) {
      return jsonFail(400, "invalid_ts", "That timestamp does not look right.");
    }
  }

  // Fail closed when the D1 binding is missing: better a loud 503 in the
  // deploy log than silently dropped events.
  if (!env.DB) {
    console.error("handleEvent: DB binding is not set");
    return jsonFail(503, "unavailable", COPY.unavailable);
  }

  // Audit fields, built server-side by the shared helper: page_url from the
  // same-origin Referer (or a validated page field), ip_hash as the SHA-256
  // of the visitor IP, user_agent truncated to 300 characters.
  const audit = await buildAuditFields(request, body);
  const createdAt = new Date().toISOString();

  try {
    await env.DB.prepare(
      "INSERT INTO conversion_events (event, listing_path, page_url, ip_hash, user_agent, created_at) VALUES (?1, ?2, ?3, ?4, ?5, ?6)"
    )
      .bind(event, listingPath, audit.page_url, audit.ip_hash, audit.user_agent, createdAt)
      .run();
  } catch (e) {
    // The database error detail is logged server-side only and never
    // returned to the browser.
    console.error("handleEvent: insert into conversion_events failed");
    return jsonFail(500, "insert_failed", COPY.generic);
  }

  return jsonOk();
}
