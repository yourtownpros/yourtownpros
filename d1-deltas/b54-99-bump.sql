INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T130517Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
