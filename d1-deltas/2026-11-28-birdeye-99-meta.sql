-- Birdeye cut dataset version bump: forces the renderer cache to re-key
-- after the rating suppressions land.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T053459Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
