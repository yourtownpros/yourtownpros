-- Batch A (2026-11-30): category_towns rows for the martial-arts trade,
-- one per Colorado town holding a moved listing (one leg of the
-- four-place trade registration: trades row, _routes.json prefix,
-- adapter VERTICALS entry, category and town data). Towns for the
-- future insert sets are added by those insert waves, not here.

INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('martial-arts', 'colorado', 'broomfield') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('martial-arts', 'colorado', 'denver') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('martial-arts', 'colorado', 'pagosa-springs') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('martial-arts', 'colorado', 'thornton') ON CONFLICT DO NOTHING;
