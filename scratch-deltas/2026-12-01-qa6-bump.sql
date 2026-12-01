UPDATE meta SET value = '20261201T211450Z' WHERE key = 'dataset_version';
INSERT INTO meta (key, value) SELECT 'dataset_version', '20261201T211450Z' WHERE NOT EXISTS (SELECT 1 FROM meta WHERE key = 'dataset_version');
