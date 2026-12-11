-- Batch 29 version bump (Dec 11 2026).
INSERT INTO meta (key, value) VALUES ('dataset_version', 'd1-20261211T100419Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
