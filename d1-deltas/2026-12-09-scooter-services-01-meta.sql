-- Dataset version bump for the scooter services update (rendered output
-- changes: Services chips + About "Listed work includes" sentence on both
-- listing pages). Fresh stamp generated 20261210T062132Z; re-stamp if the
-- ship happens much later.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T062132Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
