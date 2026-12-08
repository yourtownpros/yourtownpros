-- Dec 8 2026: register the vending-and-coin-operated trade for the YourTownVending MVP launch (Robert approved shipping ahead of Q9 in chat).
INSERT INTO trades (trade_slug, label, short_name, phrase, singular, schema_type, og_image, service_placeholder)
SELECT 'vending-and-coin-operated', 'Vending and Coin-Operated Machine Services', 'Vending & Coin-Operated', 'vending and coin-operated machine services', 'vending machine operator', 'LocalBusiness', NULL, 'Example: snack and drink machines for a warehouse break room'
WHERE NOT EXISTS (SELECT 1 FROM trades WHERE trade_slug = 'vending-and-coin-operated');
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T190127Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
