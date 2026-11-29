-- Wait 17 follow-up (Nov 29, 2026): dataset_version bump so renders re-key
-- after the Retrospect link flip above.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T103500Z') ON CONFLICT(key) DO UPDATE SET value = excluded.value;
