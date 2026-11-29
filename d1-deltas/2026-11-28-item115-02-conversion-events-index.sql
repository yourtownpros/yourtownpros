-- Item 115 conversion tracking (2026-11-28): index for the rollup queries
-- over conversion_events, which group by created_at and event. Kept in its
-- own delta file so each file carries exactly one statement.
CREATE INDEX IF NOT EXISTS idx_conversion_events_created ON conversion_events (created_at, event);
