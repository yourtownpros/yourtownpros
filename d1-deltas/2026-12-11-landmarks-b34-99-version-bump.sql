-- Batch 34 version bump (Dec 11 2026).
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T142044Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
