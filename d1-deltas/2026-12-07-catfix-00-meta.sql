INSERT INTO meta (key, value) VALUES ('dataset_version', '20261207T234108Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
