-- Batch A (2026-11-30): register the car-detailing trade in D1. Second trade
-- of the owner-approved Batch A launch; ships after restaurants. Pattern
-- follows the wave 1 limo fix and the Batch A restaurants delta 01.
-- og_image reuses the auto-repair trade image already in the trades table;
-- no new image URL is introduced. Swap when hero curation lands.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('car-detailing', 'Car Detailing', 'Car Detailing', 'car detailing', 'car detailing service', 'AutoWash', 'https://images.unsplash.com/photo-1625047509168-a7026f36de04?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: full detail and hand wash for a sedan, Saturday morning')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
