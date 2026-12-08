INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T190813Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
