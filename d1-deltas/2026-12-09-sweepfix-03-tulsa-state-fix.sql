-- Dec 9 2026 exhaustive sweep, finding L-1 (part 3): Tulsa filed under
-- Colorado. The one listing (Endless Beauty Esthetics by Alexandria,
-- 6130 E. 32nd St., Tulsa, phone (719) 289-2003) carries state='CO' in
-- the data; Tulsa is in Oklahoma. The (OK, tulsa) towns row exists with
-- coordinates (36.15398, -95.99277) and med-spas/oklahoma/tulsa is
-- registered in category_towns, so moving the listing to OK also cures
-- its sweep M-2 no-map status. The stray (med-spas, colorado, tulsa)
-- category_towns row goes away, and the two wrong-state URLs redirect
-- to their Oklahoma equivalents.
UPDATE listings SET state = 'OK', state_slug = 'oklahoma' WHERE path = 'med-spas/endless-beauty-esthetics-by-alexandria-tulsa';
DELETE FROM category_towns WHERE trade_slug = 'med-spas' AND state_slug = 'colorado' AND city_slug = 'tulsa';
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/colorado/tulsa', 'med-spas/oklahoma/tulsa', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('colorado/tulsa', 'oklahoma/tulsa', 301);
