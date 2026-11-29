INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T121147Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
