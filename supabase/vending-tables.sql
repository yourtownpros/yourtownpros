-- YourTownVending tables for the YourTownPros Supabase project.
-- Run once in the Supabase SQL editor (owner sitting). Safe to re-run:
-- every statement is IF NOT EXISTS / drop-policy-if-exists guarded.
--
-- Design: rankly-plan/vending-placement-pipeline-spec-2026-11-24.md and
-- _work/lane-vending-build/ROUTING-STATE-MACHINE.md.
--
-- How the pieces read and write:
--   * Host applications are inserted ONLY by the service role through
--     POST /api/submit/vending (status forced to NEW server-side).
--   * State transitions are written ONLY by the service role through
--     POST /api/vendor/respond (accept, pass, confirm_placement,
--     host_confirm, withdraw, service_issue).
--   * Browser reads use the signed-in user's own token under the RLS
--     select policies below: a host reads its own applications and the
--     matches on them; an operator reads its own profile and the leads
--     routed to it. There is no anonymous read path on any table.
--
-- ROUTING (Robert, pilot): to route a QUALIFIED application to a
-- verified operator, run the two statements in the ROUTING EXAMPLE at
-- the bottom of this file. The vendor then sees the lead in /vendor/
-- with a 48-hour Accept/Pass window from routed_at.

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------
-- vending_applications: one row per host application.
-- status: NEW, VERIFICATION, DECLINED, QUALIFIED, ROUTED, INTRODUCED,
-- PLACED, EXPIRED, WITHDRAWN (PASSED is recorded on the match row; the
-- application returns to QUALIFIED).
-- ---------------------------------------------------------------------
create table if not exists public.vending_applications (
  id uuid primary key default gen_random_uuid(),
  business_slug text not null,
  business_name text not null,
  user_id uuid not null,
  city text not null default '',
  business_type text not null default '',
  machine_types text[] not null default '{}',
  space_notes text not null default '',
  power_available text not null default '',
  spot_photo_path text,
  access_stairs boolean not null default false,
  access_narrow_door boolean not null default false,
  access_elevator text not null default '',
  service_hours text not null default '',
  people_per_day_band text not null default '',
  dwell_time text not null default '',
  competition_onsite boolean not null default false,
  competition_nextdoor boolean not null default false,
  notes text not null default '',
  contact_name text not null,
  contact_email text not null,
  contact_phone text not null,
  authority_attested boolean not null default false,
  age_confirmed boolean not null default false,
  age_confirmed_at timestamptz,
  status text not null default 'NEW',
  routed_operator_id uuid,
  qualified_at timestamptz,
  introduced_at timestamptz,
  placed_at timestamptz,
  moderation_notes text not null default '',
  ip_hash text not null default '',
  user_agent text not null default '',
  page_url text not null default '',
  consent_version text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists vending_applications_user_idx
  on public.vending_applications (user_id, created_at desc);
create index if not exists vending_applications_status_idx
  on public.vending_applications (status, created_at);

-- ---------------------------------------------------------------------
-- operator_profiles: one row per operator. The five verification facts:
-- claimed category listing, claim-code identity, insurance on file with
-- expiry, declared service area and machine types, good standing.
-- Robert creates and verifies rows during the pilot (no self-serve
-- verification writes; the respond route reads verified/suspended).
-- ---------------------------------------------------------------------
create table if not exists public.operator_profiles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique,
  business_slug text not null default '',
  business_name text not null default '',
  listing_claimed boolean not null default false,
  identity_verified boolean not null default false,
  insurance_on_file boolean not null default false,
  insurance_expires_on date,
  insurance_cert_ref text not null default '',
  service_area text not null default '',
  machine_types text[] not null default '{}',
  good_standing boolean not null default true,
  verified boolean not null default false,
  verified_at timestamptz,
  suspended boolean not null default false,
  suspension_reason text not null default '',
  kill_switched boolean not null default false,
  verified_placements_count integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- placement_matches: one row per routing event. A re-route after a
-- pass or a window expiry opens a new row; the history is the audit
-- trail. response: null (open), accepted, passed, no-response,
-- withdrawn.
-- ---------------------------------------------------------------------
create table if not exists public.placement_matches (
  id uuid primary key default gen_random_uuid(),
  application_id uuid not null references public.vending_applications (id),
  operator_profile_id uuid not null references public.operator_profiles (id),
  operator_business_name text not null default '',
  routed_at timestamptz not null default now(),
  responded_at timestamptz,
  response text,
  pass_reason text not null default '',
  introduced_at timestamptz,
  placed_at timestamptz,
  operator_photo_ref text,
  host_confirmed_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists placement_matches_operator_idx
  on public.placement_matches (operator_profile_id, routed_at desc);
create index if not exists placement_matches_application_idx
  on public.placement_matches (application_id, routed_at desc);

-- ---------------------------------------------------------------------
-- strike_events: host service issues and check-in findings. Two
-- unresolved rows suspend the operator (enforced in the respond route
-- at insert time and by Robert's review).
-- ---------------------------------------------------------------------
create table if not exists public.strike_events (
  id uuid primary key default gen_random_uuid(),
  application_id uuid references public.vending_applications (id),
  operator_profile_id uuid references public.operator_profiles (id),
  type text not null default 'service_issue',
  detail text not null default '',
  resolved boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists strike_events_operator_idx
  on public.strike_events (operator_profile_id, resolved);

-- ---------------------------------------------------------------------
-- Row level security: reads only, scoped to the owner. All writes go
-- through the service role (which bypasses RLS) via the two routes.
-- ---------------------------------------------------------------------
alter table public.vending_applications enable row level security;
alter table public.operator_profiles enable row level security;
alter table public.placement_matches enable row level security;
alter table public.strike_events enable row level security;

drop policy if exists vending_applications_owner_read on public.vending_applications;
create policy vending_applications_owner_read on public.vending_applications
  for select to authenticated
  using (user_id = auth.uid());

-- A verified operator reads an application only while it is routed to
-- that operator (or already introduced / placed with them), which is
-- the moment the spec allows the vendor to see host details. Keyed on
-- routed_operator_id so no policy here references placement_matches
-- (keeps the policy graph one-directional, no RLS recursion).
drop policy if exists vending_applications_routed_vendor_read on public.vending_applications;
create policy vending_applications_routed_vendor_read on public.vending_applications
  for select to authenticated
  using (
    status in ('ROUTED', 'INTRODUCED', 'PLACED')
    and routed_operator_id in (
      select id from public.operator_profiles where user_id = auth.uid()
    )
  );

drop policy if exists operator_profiles_owner_read on public.operator_profiles;
create policy operator_profiles_owner_read on public.operator_profiles
  for select to authenticated
  using (user_id = auth.uid());

-- A vendor reads only matches routed to its own profile; a host reads
-- matches on its own applications (so the status page can show the
-- introduction and the placed state).
drop policy if exists placement_matches_party_read on public.placement_matches;
create policy placement_matches_party_read on public.placement_matches
  for select to authenticated
  using (
    operator_profile_id in (
      select id from public.operator_profiles where user_id = auth.uid()
    )
    or application_id in (
      select id from public.vending_applications where user_id = auth.uid()
    )
  );

-- strike_events: no browser read policy. Robert reads them in the
-- Supabase dashboard; the respond route counts them with the service
-- role.

-- ---------------------------------------------------------------------
-- ROUTING EXAMPLE (Robert, run per lead; replace the two ids):
--
--   insert into public.placement_matches (application_id, operator_profile_id, operator_business_name)
--   select '<application uuid>', op.id, op.business_name
--   from public.operator_profiles op where op.id = '<operator profile uuid>';
--
--   update public.vending_applications
--   set status = 'ROUTED', routed_operator_id = '<operator profile uuid>',
--       updated_at = now()
--   where id = '<application uuid>' and status = 'QUALIFIED';
--
-- QUALIFYING (after the stage 2 check against the listing):
--
--   update public.vending_applications
--   set status = 'QUALIFIED', qualified_at = now(), updated_at = now()
--   where id = '<application uuid>' and status in ('NEW', 'VERIFICATION');
--
-- VERIFYING AN OPERATOR (after the five facts check out):
--
--   update public.operator_profiles
--   set verified = true, verified_at = now(), updated_at = now()
--   where id = '<operator profile uuid>';
-- ---------------------------------------------------------------------
