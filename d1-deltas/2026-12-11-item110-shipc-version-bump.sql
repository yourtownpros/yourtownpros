-- Item 110 Ship C (re-based): dataset_version bump for the ytp.css 20261211a tag change
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T234454Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
SELECT 1;
