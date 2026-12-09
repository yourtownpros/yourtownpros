INSERT INTO meta (key, value) VALUES ('dataset_version', '20261209T215820Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
