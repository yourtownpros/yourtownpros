-- Batch 44 version bump (Dec 11 2026).
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T200134Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
