-- Colab wave 2026-11-30, file 00: re-assert the limo-and-transportation trades
-- row. The original insert (2026-11-29-wave1fix-02-trades.sql) is in the tree
-- but the 4 limo listings still 404 a day later, so its application is in
-- doubt. This statement is byte-identical in effect to the original and is
-- idempotent (ON CONFLICT DO UPDATE with the same values): if the row already
-- exists, nothing changes. New filename so the delta workflow treats it as a
-- new, unapplied file.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('limo-and-transportation', 'Limo & Transportation', 'Limo & Transportation', 'limo and transportation', 'limo service', 'LocalBusiness', 'https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: airport pickup for 6 people, Friday at 6 PM')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
