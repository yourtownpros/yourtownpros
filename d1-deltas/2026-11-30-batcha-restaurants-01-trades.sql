-- Batch A (2026-11-30): register the restaurants trade in D1. First trade of
-- the owner-approved Batch A launch. Pattern follows the wave 1 limo fix
-- (2026-11-29-wave1fix-02-trades.sql). og_image reuses the food-trade image
-- already carried by bars and bakeries-and-cafes in the trades table; no new
-- image URL is introduced. Swap when hero curation lands.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('restaurants', 'Restaurants', 'Restaurants', 'restaurant', 'restaurant', 'Restaurant', 'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: table for 6 people, Friday at 7 PM')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
