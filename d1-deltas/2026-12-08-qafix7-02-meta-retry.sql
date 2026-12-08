INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T035808Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
