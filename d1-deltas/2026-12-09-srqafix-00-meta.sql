INSERT INTO meta (key, value) VALUES ('dataset_version', '20261209T212736Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
