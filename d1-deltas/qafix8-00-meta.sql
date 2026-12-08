INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T042836Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
