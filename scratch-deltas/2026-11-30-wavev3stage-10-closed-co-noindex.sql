-- Closed package v3 2026-11-30: publish_state noindex, Colorado rows.
-- All 6 rows are publish_state 'index', verified_at '2026-11-29' in the base.
-- Form follows the wave 1 FVC delta (publish_state + verified_at together).
-- Noco note: the earlier package set Noco noindex only; the v3 rule adds the badge
-- too (badge attr in 01). Noco has no static page (d1_only), so its badge renders live.
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'nails/kaylas-nails-llc-dacono';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'painting/custom-painting-professionals-broomfield';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'veterinary/adobe-creek-animal-clinic-fruita';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'towing/a-quick-tow-lakewood';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'pet-grooming/halees-puppy-love-centennial';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-11-30' WHERE path = 'auto-repair/noco-mechanical-and-alignment-loveland';
