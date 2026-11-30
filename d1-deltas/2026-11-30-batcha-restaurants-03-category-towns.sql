-- Batch A (2026-11-30): category_towns rows for the restaurants trade,
-- one per Colorado town holding a moved listing (the data leg of the
-- three-place trade registration: trades row, _routes.json prefix,
-- category and town data). Towns for the future insert set are added
-- by that insert wave, not here.

INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'arvada') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'bailey') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'basalt') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'boulder') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'canon-city') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'castle-rock') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'commerce-city') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'denver') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'durango') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'edgewater') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'fort-collins') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'glenwood-springs') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'golden') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'grand-junction') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'greeley') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'lafayette') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'lakewood') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'littleton') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'longmont') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'louisville') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'loveland') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'montrose') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'monument') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'steamboat-springs') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'thornton') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'westminster') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('restaurants', 'colorado', 'wheat-ridge') ON CONFLICT DO NOTHING;
