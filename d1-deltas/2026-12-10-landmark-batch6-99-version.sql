INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T193523Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
