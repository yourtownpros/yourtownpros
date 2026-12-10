INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T231437Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
