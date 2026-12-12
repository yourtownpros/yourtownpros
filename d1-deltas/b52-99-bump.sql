INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T032652Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
