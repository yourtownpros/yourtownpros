-- Bench deepen wave 2 D1 delta (Nov 28, 2026): bench addition listings for the
-- regenerated (deepened) Colorado town pages. Upserts only; no schema changes.
-- Dataset version bump: forces the renderer cache to re-key
-- after the deepen listings land.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T010221Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
