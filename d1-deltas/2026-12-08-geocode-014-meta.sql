INSERT INTO meta (key, value) VALUES ('dataset_version', '20261209T025651Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
