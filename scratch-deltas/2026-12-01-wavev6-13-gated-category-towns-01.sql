-- Wave 2026-12-01 (v6): category_towns rows for the gated-trades new
-- listings (companion to 12). STAGING ONLY.
-- File 1: 3 statements.
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('adult-entertainment', 'colorado', 'brighton') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('adult-entertainment', 'colorado', 'durango') ON CONFLICT DO NOTHING;
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('cannabis-dispensaries', 'colorado', 'julesburg') ON CONFLICT DO NOTHING;
