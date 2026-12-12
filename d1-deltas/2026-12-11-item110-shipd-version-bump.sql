-- Item 110 Ship D follow-on: dataset_version bump for the sitemap-misc guide URL addition
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261212T004534Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
SELECT 1;
