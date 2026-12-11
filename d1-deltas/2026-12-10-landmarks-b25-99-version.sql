INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T053659Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
