INSERT INTO meta (key, value) VALUES ('dataset_version', '20261209T210139Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
