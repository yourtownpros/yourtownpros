-- Sweep fix package version bump (LAST delta in the package). Fresh,
-- never-before-used dataset_version: it orphans every renderer cache
-- entry written under earlier version strings, which is also the H-1a
-- remedy (193 listing pages intermittently serving pre-icon header
-- copies held under recycled version keys). Generated 20261210T061011Z.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T061011Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
