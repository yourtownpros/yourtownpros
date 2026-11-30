-- Wave 1 fix 03 (Nov 30): limo rows repair. The 4 limo listings still 404 a
-- day after wave 1, with the _routes.json prefix live and the trades insert
-- re-asserted in the Colab wave (file 00). The production renderer returns a
-- clean static 404 for these paths, which its code produces only when no
-- listing row exists at the path or the row is held. This file re-asserts
-- every element idempotently, in order: the trades row, each listing's move
-- from its old auto-repair path, each redirect, and each listing's golden
-- publish_state (index) keyed on the new path. Every statement is a no-op
-- where production already matches golden, so the file is safe wherever the
-- original application actually landed.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('limo-and-transportation', 'Limo & Transportation', 'Limo & Transportation', 'limo and transportation', 'limo service', 'LocalBusiness', 'https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: airport pickup for 6 people, Friday at 6 PM')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
UPDATE listings SET path = 'limo-and-transportation/303-limovan-boulder-boulder', trade_slug = 'limo-and-transportation' WHERE path = 'auto-repair/303-limovan-boulder-boulder';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/303-limovan-boulder-boulder', 'limo-and-transportation/303-limovan-boulder-boulder', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET publish_state = 'index' WHERE path = 'limo-and-transportation/303-limovan-boulder-boulder';
UPDATE listings SET path = 'limo-and-transportation/american-eagle-limousine-service-denver', trade_slug = 'limo-and-transportation' WHERE path = 'auto-repair/american-eagle-limousine-service-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/american-eagle-limousine-service-denver', 'limo-and-transportation/american-eagle-limousine-service-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET publish_state = 'index' WHERE path = 'limo-and-transportation/american-eagle-limousine-service-denver';
UPDATE listings SET path = 'limo-and-transportation/directline-limo-centennial', trade_slug = 'limo-and-transportation' WHERE path = 'auto-repair/directline-limo-centennial';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/directline-limo-centennial', 'limo-and-transportation/directline-limo-centennial', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET publish_state = 'index' WHERE path = 'limo-and-transportation/directline-limo-centennial';
UPDATE listings SET path = 'limo-and-transportation/equity-limousine-lakewood', trade_slug = 'limo-and-transportation' WHERE path = 'auto-repair/equity-limousine-lakewood';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/equity-limousine-lakewood', 'limo-and-transportation/equity-limousine-lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET publish_state = 'index' WHERE path = 'limo-and-transportation/equity-limousine-lakewood';
