-- Wave 2026-12-01 (v6): closed pages, Colorado. Noindex step, following the Nov 30
-- closed package form (publish_state and verified_at together). Two of these
-- rows sit at publish_state 'hold' in the base; this set is their override.
-- STAGING ONLY.
-- File 1: 7 statements.
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'pest-control/ace-pest-control-inc-denver';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'locksmiths/all-about-locksmithing-llc-loveland';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'auto-repair/p1-auto-lakewood';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'nails/nails-by-jolela-littleton';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'massage/all-season-wellness-steamboat-springs';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'bars/creekside-cellars-evergreen';
UPDATE listings SET publish_state = 'noindex', verified_at = '2026-12-01' WHERE path = 'handyman/master-maintenance-mobile-techs-grand-junction';
