-- CheerLand correction, 2026-12-07: dataset_version bump so cached renders re-key after the phone removal. Applies last.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261207T203359Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
