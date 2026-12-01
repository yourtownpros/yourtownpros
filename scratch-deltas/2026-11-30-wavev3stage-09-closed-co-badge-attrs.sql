-- Closed package v3 2026-11-30: badge attrs, Colorado rows (Robert ruling for wave v3:
-- closed_existing pages get the "Permanently closed" badge attr AND publish_state noindex).
-- The badge renderer shipped this morning (main 4f59729d): it renders the badge when
-- attrs_json includes "Permanently closed". Every row below carries attrs_json = '[]'
-- in the base, so each set is exact. All 6 rows are publish_state 'index' in the base;
-- their noindex change is in 02. Fresh resolution against the constructed base
-- (postcardetailing + martial-arts + accounting deltas), not carried from the earlier
-- package: in this base the earlier package's badge data is NOT present.
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'nails/kaylas-nails-llc-dacono';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'painting/custom-painting-professionals-broomfield';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'veterinary/adobe-creek-animal-clinic-fruita';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'towing/a-quick-tow-lakewood';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'pet-grooming/halees-puppy-love-centennial';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'auto-repair/noco-mechanical-and-alignment-loveland';
