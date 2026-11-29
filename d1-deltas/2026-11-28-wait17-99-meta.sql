-- Wait 17 dataset version bump: forces the renderer cache to re-key
-- after the link flips land.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T042045Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
