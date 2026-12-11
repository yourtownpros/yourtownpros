-- Batch 29 fix version bump (Dec 11 2026).
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T102314Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
