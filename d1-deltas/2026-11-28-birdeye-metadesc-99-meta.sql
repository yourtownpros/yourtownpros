-- Birdeye meta_desc closure dataset version bump: forces the renderer cache
-- to re-key after the meta_desc nulls land. Must land after the main Birdeye
-- cut's 99-meta bump; this filename sorts after it.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T054537Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
