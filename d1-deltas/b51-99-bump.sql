INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T025429Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
