-- Precision Auto Care (Omaha) removal (Robert, Dec 9, 2026): the former
-- owner confirmed the business is permanently closed and asked for the
-- listing, its phone number, and any quote/lead routing to be removed.
-- Mirrors the AI Foot Reflexology removal of Dec 7, 2026: the delete form
-- follows d1-deltas/2026-12-07-cheerland-05-highfive.sql and the held
-- tombstone stub follows d1-deltas/2026-12-07-ai-foot-tombstone.sql.
-- One deliberate difference: NO redirect row is added. AI Foot got a 301
-- because a successor business operates at its address; here the owner
-- asked for deletion, there is no successor, and the URL must 404.
DELETE FROM listings WHERE path = 'auto-repair/precision-auto-care-omaha';
DELETE FROM similar_pros WHERE path = 'auto-repair/precision-auto-care-omaha' OR similar_path = 'auto-repair/precision-auto-care-omaha';
DELETE FROM redirects WHERE to_path = 'auto-repair/precision-auto-care-omaha';
-- Tombstone: a held stub at the same path flags the business in the data
-- so no future import, enrichment pass, or dedupe can silently revive it.
-- Phone is deliberately EMPTY: (402) 350-1897 must never be re-attached
-- to this business.
INSERT OR IGNORE INTO listings (path, trade_slug, slug, name, city, state, state_slug, city_slug, address, lat, lng, publish_state, indexable, verified_fact_count)
VALUES ('auto-repair/precision-auto-care-omaha', 'auto-repair', 'precision-auto-care-omaha', 'Precision Auto Care', 'Omaha', 'NE', 'nebraska', 'omaha', NULL, 41.25626, -95.94043, 'hold', 0, 0);
