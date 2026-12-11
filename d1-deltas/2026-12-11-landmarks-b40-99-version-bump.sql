-- Batch 40 version bump (Dec 11 2026).
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T180250Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
