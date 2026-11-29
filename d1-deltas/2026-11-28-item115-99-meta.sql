-- Item 115 conversion tracking (2026-11-28): dataset_version bump, so the
-- version flips only after the conversion_events deltas above have applied.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T053500Z') ON CONFLICT(key) DO UPDATE SET value = excluded.value;
