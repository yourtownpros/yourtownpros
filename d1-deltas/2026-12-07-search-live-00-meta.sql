INSERT INTO meta (key, value) VALUES ('dataset_version', '20261207T222147Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
