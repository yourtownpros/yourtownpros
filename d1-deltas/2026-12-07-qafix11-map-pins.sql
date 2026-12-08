-- QA fix 11 (Dec 7, 2026): map-pin data repairs.
-- Hartford, CT carried Honolulu's coordinates (21.31, -157.86);
-- Hartford is 41.7637, -72.6851. The bad centroid dragged the
-- Connecticut state bubble and Hartford distance math.
UPDATE towns SET lat = 41.763711, lng = -72.685093 WHERE state = 'CT' AND city_slug = 'hartford';
-- Phantom Gaithersburg town row filed under Colorado; the real
-- Gaithersburg is Maryland (its own MD row exists, all listings
-- are MD). The CO row polluted Colorado town lists and averages.
DELETE FROM towns WHERE state = 'CO' AND city_slug = 'gaithersburg';
-- Priority Plumbing (Littleton, CO) pin sat exactly +1.00 degree
-- of latitude north of its Littleton address (40.58 vs 39.58).
UPDATE listings SET lat = 39.5804842 WHERE path = 'plumbers/priority-plumbing-and-heating-littleton-littleton';
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T055702Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
