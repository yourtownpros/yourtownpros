// POST /api/submit/vending
// YourTownVending host application route, on the form ingestion build
// (roadmap item 9) shared library, same flow as /api/submit/claim:
// JSON body only, honeypot, Turnstile siteverify fail-closed, session
// check, field validation, attestation gates, server-side row assembly,
// service role insert. The status is forced to "NEW" here (the routing
// state machine's entry state) and is never taken from the request body.
// The Turnstile token is verified and then discarded.
//
// Program design: rankly-plan/vending-placement-pipeline-spec-2026-11-24.md
// and _work/lane-vending-build/ROUTING-STATE-MACHINE.md. The row lands in
// Supabase `vending_applications`; the table is created by
// supabase/vending-tables.sql (owner-run, one paste).

import {
  COPY,
  buildAuditFields,
  cleanString,
  clientIp,
  insertRow,
  jsonFail,
  jsonOk,
  validateSession,
  verifyTurnstile
} from "../_lib.js";

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const SLUG_RE = /^[A-Za-z0-9][A-Za-z0-9\-_/]*$/;

const MACHINE_TYPES = [
  "snack-drink",
  "claw-crane",
  "gumball-capsule",
  "arcade",
  "massage-chairs",
  "photo-booth",
  "ice-water",
  "other"
];
const POWER = ["outlet-at-spot", "outlet-nearby", "no-outlet", "not-sure"];
const PEOPLE_BANDS = ["under-25", "25-75", "75-200", "200-500", "over-500"];
const DWELL = ["in-and-out", "15-45", "45-120", "over-120"];

const LIMITS = {
  business_slug: 200,
  business_name: 300,
  city: 120,
  business_type: 160,
  space_notes: 1000,
  access_elevator: 200,
  service_hours: 200,
  notes: 1000,
  contact_name: 200,
  contact_email: 254,
  contact_phone: 40,
  spot_photo_path: 400
};

const TOO_LONG = "That entry is too long. Shorten it and try again.";

function cleanBool(v) {
  return v === true;
}

function cleanEnum(v, allowed) {
  const s = cleanString(v);
  return allowed.indexOf(s) !== -1 ? s : "";
}

function cleanTypes(v) {
  if (!Array.isArray(v)) return [];
  const out = [];
  for (const item of v) {
    const s = cleanString(item);
    if (MACHINE_TYPES.indexOf(s) !== -1 && out.indexOf(s) === -1) out.push(s);
  }
  return out;
}

export async function onRequestPost(context) {
  return handleVending(context);
}

export async function onRequest(context) {
  if (context.request.method === "POST") return handleVending(context);
  return jsonFail(405, "method_not_allowed", "This address only accepts a submitted form.");
}

async function handleVending(context) {
  const request = context.request;
  const env = context.env;

  let body = null;
  try {
    body = await request.json();
  } catch (e) {
    return jsonFail(400, "bad_json", COPY.generic);
  }
  if (!body || typeof body !== "object") {
    return jsonFail(400, "bad_json", COPY.generic);
  }

  // Honeypot: a filled company_website means a bot; answer with the
  // success shape and insert nothing.
  if (typeof body.company_website === "string" && body.company_website.trim() !== "") {
    return jsonOk();
  }

  const token = cleanString(body.turnstile_token);
  if (!token) {
    return jsonFail(400, "turnstile_missing", COPY.turnstileFailed);
  }

  const verdict = await verifyTurnstile(env, token, clientIp(request), "vending");
  if (!verdict.ok) {
    return jsonFail(verdict.status, verdict.code, verdict.message);
  }

  // Applications come from claimed businesses only; the session is the
  // gate, and user_id is taken from the validated token only.
  const user = await validateSession(env, body.access_token);
  if (!user) {
    return jsonFail(
      401,
      "unauthorized",
      "Sign in to send your application, then try again."
    );
  }

  const fields = {};
  const businessSlug = cleanString(body.business_slug);
  const businessName = cleanString(body.business_name);
  const city = cleanString(body.city);
  const businessType = cleanString(body.business_type);
  const machineTypes = cleanTypes(body.machine_types);
  const spaceNotes = cleanString(body.space_notes);
  const powerAvailable = cleanEnum(body.power_available, POWER);
  const spotPhotoPath = cleanString(body.spot_photo_path);
  const accessElevator = cleanString(body.access_elevator);
  const serviceHours = cleanString(body.service_hours);
  const peopleBand = cleanEnum(body.people_per_day_band, PEOPLE_BANDS);
  const dwellTime = cleanEnum(body.dwell_time, DWELL);
  const notes = cleanString(body.notes);
  const contactName = cleanString(body.contact_name);
  const contactEmail = cleanString(body.contact_email);
  const contactPhone = cleanString(body.contact_phone);

  if (!businessSlug || !businessName) {
    fields.pick = "Your claimed business did not come through. Go back to your dashboard and open the application from there.";
  } else if (
    businessSlug.length > LIMITS.business_slug ||
    !SLUG_RE.test(businessSlug) ||
    businessSlug.indexOf("..") !== -1
  ) {
    fields.pick = TOO_LONG;
  }
  if (businessName.length > LIMITS.business_name) fields.pick = TOO_LONG;
  if (city.length > LIMITS.city) fields.city = TOO_LONG;
  if (businessType.length > LIMITS.business_type) fields.business_type = TOO_LONG;
  if (machineTypes.length === 0) {
    fields.machine_types = "Pick at least one machine type you are open to.";
  }
  if (spaceNotes.length > LIMITS.space_notes) fields.space_notes = TOO_LONG;
  if (!powerAvailable) {
    fields.power_available = "Choose the power option that fits the spot.";
  }
  if (spotPhotoPath) {
    // Photo uploads are browser-direct to storage; the route receives
    // only the path, which must sit under the signed-in user's folder.
    if (
      spotPhotoPath.length > LIMITS.spot_photo_path ||
      spotPhotoPath.indexOf(user.id + "/") !== 0 ||
      spotPhotoPath.indexOf("..") !== -1
    ) {
      fields.spot_photo = "That photo link does not look right. Try the upload again, or send the application without it.";
    }
  }
  if (accessElevator.length > LIMITS.access_elevator) fields.access_elevator = TOO_LONG;
  if (serviceHours.length > LIMITS.service_hours) fields.service_hours = TOO_LONG;
  if (!peopleBand) {
    fields.people_per_day_band = "Choose about how many people come through on a typical day.";
  }
  if (!dwellTime) {
    fields.dwell_time = "Choose how long people typically stay.";
  }
  if (notes.length > LIMITS.notes) fields.notes = TOO_LONG;
  if (!contactName) {
    fields.name = "Enter the contact name.";
  } else if (contactName.length > LIMITS.contact_name) {
    fields.name = TOO_LONG;
  }
  if (!contactPhone) {
    fields.phone = "Enter the contact phone number.";
  } else if (contactPhone.length > LIMITS.contact_phone) {
    fields.phone = TOO_LONG;
  }
  if (!contactEmail) {
    fields.email = "Enter the contact email address.";
  } else if (contactEmail.length > LIMITS.contact_email || !EMAIL_RE.test(contactEmail)) {
    fields.email = "That email address does not look complete. Check it and try again.";
  }

  if (Object.keys(fields).length > 0) {
    return jsonFail(400, "validation_failed", "Check the highlighted fields and try again.", {
      fields: fields
    });
  }

  // Attestation gates, mirroring the claim route's affirmation gate.
  if (body.authority_attested !== true) {
    return jsonFail(400, "authority_required", "Confirm that you are the owner or authorized manager and your lease permits vending machines.", {
      fields: { authority: "Confirm that you are the owner or authorized manager and your lease permits vending machines." }
    });
  }
  if (body.age_confirmed !== true) {
    return jsonFail(400, "age_required", "Please confirm that you are 18 or older.", {
      fields: { age: "Please confirm that you are 18 or older." }
    });
  }

  const audit = await buildAuditFields(request, body);
  const row = {
    business_slug: businessSlug,
    business_name: businessName,
    user_id: user.id,
    city: city,
    business_type: businessType,
    machine_types: machineTypes,
    space_notes: spaceNotes,
    power_available: powerAvailable,
    access_stairs: cleanBool(body.access_stairs),
    access_narrow_door: cleanBool(body.access_narrow_door),
    access_elevator: accessElevator,
    service_hours: serviceHours,
    people_per_day_band: peopleBand,
    dwell_time: dwellTime,
    competition_onsite: cleanBool(body.competition_onsite),
    competition_nextdoor: cleanBool(body.competition_nextdoor),
    notes: notes,
    contact_name: contactName,
    contact_email: contactEmail,
    contact_phone: contactPhone,
    authority_attested: true,
    age_confirmed: true,
    age_confirmed_at: new Date().toISOString(),
    status: "NEW",
    ip_hash: audit.ip_hash,
    user_agent: audit.user_agent,
    page_url: audit.page_url,
    consent_version: audit.consent_version
  };
  if (spotPhotoPath) row.spot_photo_path = spotPhotoPath;

  const inserted = await insertRow(env, "vending_applications", row);
  if (!inserted) {
    return jsonFail(500, "insert_failed", COPY.generic);
  }

  return jsonOk();
}
