-- Bench 2-listing chunk 2 D1 delta (Nov 29, 2026): bench listings for the
-- new Colorado town pages. Upserts only; no schema changes.
-- Dataset version bump: forces the renderer cache to re-key
-- after the bench2 chunk 2 listings land.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T104446Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
