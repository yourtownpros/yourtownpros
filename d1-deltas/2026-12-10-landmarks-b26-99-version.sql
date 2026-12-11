INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T062036Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
