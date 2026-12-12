-- Item 108: dataset_version bump for the sitemap-misc policy URL addition
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T005906Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
SELECT 1;
