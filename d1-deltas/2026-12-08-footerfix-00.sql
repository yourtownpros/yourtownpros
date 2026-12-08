INSERT INTO redirects (from_path, to_path, status) VALUES ('cleaners-laundry', 'cleaners', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('how-it-works', 'about', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('business/dashboard', 'for-business', 301);
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T012859Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
