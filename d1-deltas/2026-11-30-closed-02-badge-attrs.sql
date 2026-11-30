-- Closed package 2026-11-30: badge data for the 5 flag-only CO pages (Robert ruling Nov 30, 2026).
-- Each UPDATE stages the "Permanently closed" entry in attrs_json, the field the renderer's
-- Item 52 badge block (h1block) already reads. The renderer change that turns this entry into
-- a visible badge ships separately (see PACKAGE.md); until it lands, these rows render
-- unchanged. Every row below carries attrs_json = '[]' today, so the set is exact.
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'nails/kaylas-nails-llc-dacono';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'painting/custom-painting-professionals-broomfield';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'veterinary/adobe-creek-animal-clinic-fruita';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'towing/a-quick-tow-lakewood';
UPDATE listings SET attrs_json = '["Permanently closed"]' WHERE path = 'pet-grooming/halees-puppy-love-centennial';
