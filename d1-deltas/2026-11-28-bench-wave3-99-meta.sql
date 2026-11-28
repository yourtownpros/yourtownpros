-- YourTownPros D1 delta (STAGED, NOT APPLIED)
-- Bench wave 3 dataset_version bump. Apply ONLY after all
-- 2026-11-28-bench-wave3-*-listings.sql files have applied, so no render
-- is cached under the new version before the data exists.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261128T191245Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
