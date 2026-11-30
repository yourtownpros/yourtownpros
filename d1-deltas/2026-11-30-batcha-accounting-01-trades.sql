-- Batch A (2026-11-30): register the accounting-and-tax trade in D1. Fourth
-- trade of the owner-approved Batch A launch; ships after martial-arts.
-- Pattern follows the wave 1 limo fix and the Batch A restaurants delta 01.
-- schema_type AccountingService is the schema.org type for an accounting
-- practice and the type the source data itself carries for these rows
-- (the category-map lane recorded AccountingService for every named
-- accounting string). og_image reuses the architects trade image already
-- in the trades table; no new image URL is introduced. Swap when hero
-- curation lands.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
VALUES ('accounting-and-tax', 'Accounting and Tax', 'Accounting and Tax', 'accounting and tax', 'accounting firm', 'AccountingService', 'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: monthly bookkeeping and a year-end tax return for a small retail shop')
ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
