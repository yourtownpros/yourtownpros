INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T222524Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
