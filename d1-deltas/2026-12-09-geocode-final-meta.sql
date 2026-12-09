INSERT INTO meta (key, value) VALUES ('dataset_version', '20261209T162100Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
