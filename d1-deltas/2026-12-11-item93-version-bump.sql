-- Item 93: dataset_version bump for the breadcrumb state-hub up-link renderer change
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T012136Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
SELECT 1;
