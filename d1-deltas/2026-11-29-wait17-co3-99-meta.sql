INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T115649Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
