-- Item 110 Ship A (re-based onto Dec 11 main): dataset_version bump for the card formatting renderer ship.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261211T213424Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
