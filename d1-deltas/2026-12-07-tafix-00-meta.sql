INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T012730Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
