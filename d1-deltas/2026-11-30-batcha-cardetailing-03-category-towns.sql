-- Batch A (2026-11-30): category_towns rows for the car-detailing trade,
-- one per Colorado town holding a moved listing (the data leg of the
-- three-place trade registration: trades row, _routes.json prefix,
-- category and town data). Towns for the future insert sets are added
-- by those insert waves, not here.

INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'arvada') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'bayfield') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'broomfield') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'canon-city') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'castle-pines') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'dacono') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'elizabeth') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'englewood') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'erie') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'fort-collins') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'johnstown') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'keenesburg') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'lakewood') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'lone-tree') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'milliken') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'northglenn') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'pueblo') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'rifle') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'severance') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'sterling') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'thornton') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'wellington') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'westminster') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('car-detailing', 'colorado', 'windsor') ON CONFLICT DO NOTHING;
