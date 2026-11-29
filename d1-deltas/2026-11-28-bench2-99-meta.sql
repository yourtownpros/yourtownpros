-- Bench wave 2 D1 delta (Nov 28, 2026): bench listings for the
-- new Colorado town pages. Upserts only; no schema changes.
-- Dataset version bump: forces the renderer cache to re-key
-- after the bench2 listings land.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T055131Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
