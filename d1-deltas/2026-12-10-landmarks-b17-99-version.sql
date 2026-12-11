INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T015840Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
