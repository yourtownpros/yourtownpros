INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T052621Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
