-- Bench singles D1 delta (Nov 29, 2026): bench listings for the new
-- single-listing Colorado town pages. Upserts only; no schema changes.
-- Dataset version bump: forces the renderer cache to re-key
-- after the bench singles listings land.
-- PLACEHOLDER STAMP: regenerate this file with a fresh UTC
-- dataset_version stamp at ship time; do not push as-is.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T121346Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
