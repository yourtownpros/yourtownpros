-- Item 115 conversion tracking (2026-11-28): create the conversion_events
-- table written by functions/api/event.js (POST /api/event). One row per
-- anonymous conversion event (call_click, website_click, directions_click,
-- quote_submit, featured_checkout_start). No PII: ip_hash is a SHA-256 hash,
-- user_agent is truncated server-side, created_at is the server timestamp.
CREATE TABLE IF NOT EXISTS conversion_events (id INTEGER PRIMARY KEY AUTOINCREMENT, event TEXT NOT NULL, listing_path TEXT NOT NULL, page_url TEXT, ip_hash TEXT, user_agent TEXT, created_at TEXT NOT NULL);
