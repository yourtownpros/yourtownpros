INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T062547Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
