INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T204919Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
