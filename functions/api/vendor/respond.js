// POST /api/vendor/respond
// YourTownVending state transitions, enforced server-side against the
// routing state machine (_work/lane-vending-build/ROUTING-STATE-MACHINE.md).
// One route, an `action` field, and every action re-checks the session,
// the actor's ownership of the row it touches, and the current state
// before it writes. All writes use the service role; the browser never
// writes these tables directly.
//
// Actions:
//   accept            vendor, match ROUTED -> application INTRODUCED
//   pass              vendor, match ROUTED -> application back to QUALIFIED
//   confirm_placement vendor, application INTRODUCED -> placed_at + photo ref
//   host_confirm      host, INTRODUCED + placed_at -> application PLACED,
//                     operator placements count +1
//   withdraw          host, any pre-PLACED state -> application WITHDRAWN,
//                     open match closes
//   service_issue     host, application PLACED -> strike_events row;
//                     two unresolved strikes suspend the operator
//
// Timers (48-hour window expiry, 30-day lead expiry, 30-day check-in,
// insurance reminders) are not in this route; they run as scheduled jobs
// against the same tables.

import {
  SUPABASE_URL,
  cleanString,
  insertRow,
  jsonFail,
  jsonOk,
  validateSession
} from "../_lib.js";

const GENERIC =
  "Something went wrong on our side and nothing was changed. Please try again in a few minutes.";
const PHOTO_LIMIT = 400;
const REASON_LIMIT = 300;
const ISSUE_LIMIT = 1000;

function svcHeaders(env) {
  return {
    apikey: env.SUPABASE_SERVICE_ROLE_KEY,
    Authorization: "Bearer " + env.SUPABASE_SERVICE_ROLE_KEY,
    "Content-Type": "application/json"
  };
}

async function svcGet(env, path) {
  try {
    const res = await fetch(SUPABASE_URL + "/rest/v1/" + path, {
      headers: svcHeaders(env)
    });
    if (!res.ok) return null;
    const rows = await res.json();
    return Array.isArray(rows) ? rows : null;
  } catch (e) {
    return null;
  }
}

async function svcPatch(env, table, filter, patch) {
  try {
    const res = await fetch(
      SUPABASE_URL + "/rest/v1/" + table + "?" + filter,
      {
        method: "PATCH",
        headers: Object.assign(svcHeaders(env), { Prefer: "return=minimal" }),
        body: JSON.stringify(patch)
      }
    );
    return res.ok;
  } catch (e) {
    return false;
  }
}

function nowIso() {
  return new Date().toISOString();
}

export async function onRequestPost(context) {
  return handleRespond(context);
}

export async function onRequest(context) {
  if (context.request.method === "POST") return handleRespond(context);
  return jsonFail(405, "method_not_allowed", "This address only accepts a submitted action.");
}

async function handleRespond(context) {
  const request = context.request;
  const env = context.env;
  if (!env.SUPABASE_SERVICE_ROLE_KEY) {
    return jsonFail(503, "unavailable", GENERIC);
  }

  let body = null;
  try {
    body = await request.json();
  } catch (e) {
    return jsonFail(400, "bad_json", GENERIC);
  }
  if (!body || typeof body !== "object") {
    return jsonFail(400, "bad_json", GENERIC);
  }

  const user = await validateSession(env, body.access_token);
  if (!user) {
    return jsonFail(401, "unauthorized", "Sign in first, then try again.");
  }

  const action = cleanString(body.action);
  const matchId = cleanString(body.match_id);
  const applicationId = cleanString(body.application_id);

  if (action === "accept" || action === "pass" || action === "confirm_placement") {
    return vendorAction(env, user, action, matchId, body);
  }
  if (action === "withdraw" || action === "host_confirm" || action === "service_issue") {
    return hostAction(env, user, action, applicationId, body);
  }
  return jsonFail(400, "unknown_action", "That action is not available.");
}

async function loadProfile(env, userId) {
  const rows = await svcGet(
    env,
    "operator_profiles?select=*&user_id=eq." + encodeURIComponent(userId) + "&limit=1"
  );
  return rows && rows.length ? rows[0] : null;
}

async function loadMatch(env, matchId) {
  if (!matchId) return null;
  const rows = await svcGet(
    env,
    "placement_matches?select=*&id=eq." + encodeURIComponent(matchId) + "&limit=1"
  );
  return rows && rows.length ? rows[0] : null;
}

async function loadApplication(env, applicationId) {
  if (!applicationId) return null;
  const rows = await svcGet(
    env,
    "vending_applications?select=*&id=eq." + encodeURIComponent(applicationId) + "&limit=1"
  );
  return rows && rows.length ? rows[0] : null;
}

async function vendorAction(env, user, action, matchId, body) {
  const profile = await loadProfile(env, user.id);
  if (!profile || !profile.verified || profile.suspended) {
    return jsonFail(403, "not_verified", "Your vendor verification is not active, so this lead is not available.");
  }
  const match = await loadMatch(env, matchId);
  if (!match || match.operator_profile_id !== profile.id) {
    return jsonFail(404, "not_found", "That lead is not routed to you.");
  }
  const app = await loadApplication(env, match.application_id);
  if (!app) return jsonFail(404, "not_found", "That application is no longer available.");
  const ts = nowIso();

  if (action === "accept") {
    if (match.response || app.status !== "ROUTED") {
      return jsonFail(409, "state_conflict", "This lead has already been answered or is no longer routed.");
    }
    const okM = await svcPatch(env, "placement_matches", "id=eq." + match.id, {
      response: "accepted",
      responded_at: ts,
      introduced_at: ts
    });
    if (!okM) return jsonFail(500, "write_failed", GENERIC);
    const okA = await svcPatch(env, "vending_applications", "id=eq." + app.id, {
      status: "INTRODUCED",
      introduced_at: ts
    });
    if (!okA) return jsonFail(500, "write_failed", GENERIC);
    return jsonOk({ status: "INTRODUCED" });
  }

  if (action === "pass") {
    if (match.response || app.status !== "ROUTED") {
      return jsonFail(409, "state_conflict", "This lead has already been answered or is no longer routed.");
    }
    const reason = cleanString(body.pass_reason);
    if (reason.length > REASON_LIMIT) {
      return jsonFail(400, "validation_failed", "Shorten the reason and try again.");
    }
    const okM = await svcPatch(env, "placement_matches", "id=eq." + match.id, {
      response: "passed",
      responded_at: ts,
      pass_reason: reason
    });
    if (!okM) return jsonFail(500, "write_failed", GENERIC);
    const okA = await svcPatch(env, "vending_applications", "id=eq." + app.id, {
      status: "QUALIFIED",
      routed_operator_id: null
    });
    if (!okA) return jsonFail(500, "write_failed", GENERIC);
    return jsonOk({ status: "QUALIFIED" });
  }

  // confirm_placement
  if (app.status !== "INTRODUCED" || match.response !== "accepted") {
    return jsonFail(409, "state_conflict", "This placement is not waiting on a confirmation.");
  }
  if (match.placed_at) {
    return jsonFail(409, "state_conflict", "This placement is already marked installed; it is waiting on the business to confirm.");
  }
  const photoPath = cleanString(body.photo_path);
  if (
    !photoPath ||
    photoPath.length > PHOTO_LIMIT ||
    photoPath.indexOf(user.id + "/") !== 0 ||
    photoPath.indexOf("..") !== -1
  ) {
    return jsonFail(400, "validation_failed", "Add a photo of the placed machine so the business can confirm it.");
  }
  const okM = await svcPatch(env, "placement_matches", "id=eq." + match.id, {
    placed_at: ts,
    operator_photo_ref: photoPath
  });
  if (!okM) return jsonFail(500, "write_failed", GENERIC);
  return jsonOk({ status: "AWAITING_HOST_CONFIRM" });
}

async function hostAction(env, user, action, applicationId, body) {
  const app = await loadApplication(env, applicationId);
  if (!app || app.user_id !== user.id) {
    return jsonFail(404, "not_found", "That application is not on your account.");
  }
  const ts = nowIso();

  if (action === "withdraw") {
    if (app.status === "PLACED" || app.status === "WITHDRAWN" || app.status === "DECLINED" || app.status === "EXPIRED") {
      return jsonFail(409, "state_conflict", "This application can no longer be withdrawn.");
    }
    const okA = await svcPatch(env, "vending_applications", "id=eq." + app.id, {
      status: "WITHDRAWN"
    });
    if (!okA) return jsonFail(500, "write_failed", GENERIC);
    if (app.status === "ROUTED" || app.status === "INTRODUCED") {
      await svcPatch(
        env,
        "placement_matches",
        "application_id=eq." + app.id + "&response=is.null",
        { response: "withdrawn", responded_at: ts }
      );
    }
    return jsonOk({ status: "WITHDRAWN" });
  }

  if (action === "host_confirm") {
    if (app.status !== "INTRODUCED") {
      return jsonFail(409, "state_conflict", "This placement is not waiting on your confirmation.");
    }
    const rows = await svcGet(
      env,
      "placement_matches?select=*&application_id=eq." + app.id + "&response=eq.accepted&placed_at=not.is.null&limit=1"
    );
    const match = rows && rows.length ? rows[0] : null;
    if (!match) {
      return jsonFail(409, "state_conflict", "The operator has not marked the machine installed yet.");
    }
    const okM = await svcPatch(env, "placement_matches", "id=eq." + match.id, {
      host_confirmed_at: ts
    });
    if (!okM) return jsonFail(500, "write_failed", GENERIC);
    const okA = await svcPatch(env, "vending_applications", "id=eq." + app.id, {
      status: "PLACED",
      placed_at: ts
    });
    if (!okA) return jsonFail(500, "write_failed", GENERIC);
    // The PLACED transition is the program's money hook and the
    // operator's verified placements count.
    const profile = await svcGet(
      env,
      "operator_profiles?select=id,verified_placements_count&id=eq." + match.operator_profile_id + "&limit=1"
    );
    if (profile && profile.length) {
      await svcPatch(env, "operator_profiles", "id=eq." + match.operator_profile_id, {
        verified_placements_count: (profile[0].verified_placements_count || 0) + 1
      });
    }
    return jsonOk({ status: "PLACED" });
  }

  // service_issue
  if (app.status !== "PLACED") {
    return jsonFail(409, "state_conflict", "Service issues open once a machine is placed.");
  }
  const detail = cleanString(body.detail);
  if (!detail) {
    return jsonFail(400, "validation_failed", "Tell us what is wrong with the machine or the service.");
  }
  if (detail.length > ISSUE_LIMIT) {
    return jsonFail(400, "validation_failed", "Shorten the report and try again.");
  }
  const rows = await svcGet(
    env,
    "placement_matches?select=operator_profile_id&application_id=eq." + app.id + "&response=eq.accepted&limit=1"
  );
  const operatorProfileId = rows && rows.length ? rows[0].operator_profile_id : null;
  const okI = await insertRow(env, "strike_events", {
    application_id: app.id,
    operator_profile_id: operatorProfileId,
    type: "service_issue",
    detail: detail,
    resolved: false
  });
  if (!okI) return jsonFail(500, "write_failed", GENERIC);
  if (operatorProfileId) {
    const open = await svcGet(
      env,
      "strike_events?select=id&operator_profile_id=eq." + operatorProfileId + "&resolved=eq.false"
    );
    if (open && open.length >= 2) {
      await svcPatch(env, "operator_profiles", "id=eq." + operatorProfileId, {
        suspended: true,
        suspension_reason: "Two unresolved host reports"
      });
    }
  }
  return jsonOk({ status: "RECORDED" });
}
