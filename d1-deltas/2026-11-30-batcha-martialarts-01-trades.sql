-- Batch A (2026-11-30): register the martial-arts trade in D1. Third trade
-- of the owner-approved Batch A launch; ships after car-detailing. Pattern
-- follows the wave 1 limo fix and the Batch A restaurants delta 01.
-- og_image reuses the fitness trade image already in the trades table;
-- no new image URL is introduced. Swap when hero curation lands.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('martial-arts', 'Martial Arts', 'Martial Arts', 'martial arts', 'martial arts school', 'SportsActivityLocation', 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: beginner karate classes for a 9 year old')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
