-- QA Pass 4 (Dec 1 2026): the stored meta_desc for Length and Co carries
-- internal conflict-note language ("Birdeye lists 520 N Main St;
-- directories list ...") and publishes it as the page description.
-- Null it so the renderer generates a clean description.
UPDATE listings SET meta_desc = NULL WHERE path = 'hair-salons/length-and-co-pueblo' AND meta_desc = '';
UPDATE meta SET value = '20261201T081500Z' WHERE key = 'dataset_version';
