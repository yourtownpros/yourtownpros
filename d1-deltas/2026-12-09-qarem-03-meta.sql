-- QA remainder package version bump (LAST delta in the package). Fresh,
-- never-before-used dataset_version: it orphans renderer cache entries
-- written under earlier version strings, so the JSON-LD change, the
-- Sassafras hold and the town centers render from one data state.
-- Generated 20261210T070706Z.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T070706Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
