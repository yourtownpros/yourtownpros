INSERT INTO meta (key, value) VALUES ('dataset_version', '20261207T205406Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
