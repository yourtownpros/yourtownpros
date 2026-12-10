-- Dec 10 2026: dataset_version bump for the Statues & Landmarks category build.
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261210T154524Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
