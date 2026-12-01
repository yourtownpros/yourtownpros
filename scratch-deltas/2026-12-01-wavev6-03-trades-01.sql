-- Wave 2026-12-01 (v6): trades row for chimney, the one of 5 missing trades
-- that is not held. The four Nov 30 held trades (breweries, counseling-and-
-- therapy, powersports-and-trailers, fencing) are parked with their listings
-- until the mapping-fix hold is lifted. STAGING ONLY.
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder) VALUES ('chimney', 'Chimney Services', 'Chimney Services', 'chimney sweep', 'chimney sweep', 'HomeAndConstructionBusiness', 'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?auto=format&fit=crop&w=1200&h=630&q=70', 'Example: chimney cleaning before winter, two flues') ON CONFLICT (trade_slug) DO UPDATE SET label = excluded.label, short_name = excluded.short_name, phrase = excluded.phrase, singular = excluded.singular, schema_type = excluded.schema_type, og_image = excluded.og_image, service_placeholder = excluded.service_placeholder;
