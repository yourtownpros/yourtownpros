-- QA remainder 2026-12-09, item 5 (sweep finding M-2 remainder): town
-- centers for the 12 real towns whose towns row carries NULL lat/lng, so
-- their town pages, category pages and listing city-fallback maps have no
-- center. Every coordinate below is sourced; nothing is estimated.
--
-- (a) Median of the town's own listings' Census-geocoded coordinates
--     (Dec 8-9 Census geocoding pass, accepted results in
--     _work/geocode-pass/results.csv; those coordinates are already live
--     on the production listing rows -- this delta only fills the towns
--     row the pass never touched):
--     Bellvue CO  n=6  listings, Eaton CO n=17, Glendale CO n=52,
--     Kersey CO n=3, Sedalia CO n=7.
-- (b) U.S. Census Bureau 2024 Gazetteer national places file, INTPTLAT /
--     INTPTLONG (the place's official internal point), for towns with no
--     in-hand listing coordinates (or, for Calhan, whose six geocoded
--     listings split into two clusters ~20 km apart whose median falls
--     between them in open prairie; the Census internal point coincides
--     with the in-town cluster):
--     Calhan CO GEOID 0811260, Security-Widefield CO GEOID 0868847,
--     Aspen Park CO GEOID 0803730, Lakeside CO GEOID 0842495,
--     Tabernash CO GEOID 0876190, Boynton Beach FL GEOID 1207875,
--     Kingston NY GEOID 3639727.
--
-- NOT included (no coordinates invented): the pseudo-towns f-street-salida,
-- pine-st-boulder, walnut-st-boulder, front-range-and-mountains-colorado
-- and all-areas are not real places; they are junk-town re-filing
-- candidates and stay coord-less until that ruling.
-- This delta changes only the towns row center: listing pins stay
-- listing-level, and no listing row is touched.
UPDATE towns SET lat=40.687154, lng=-105.472642 WHERE state='CO' AND city_slug='bellvue';
UPDATE towns SET lat=40.526371, lng=-104.711849 WHERE state='CO' AND city_slug='eaton';
UPDATE towns SET lat=39.702576, lng=-104.938199 WHERE state='CO' AND city_slug='glendale';
UPDATE towns SET lat=40.392094, lng=-104.563809 WHERE state='CO' AND city_slug='kersey';
UPDATE towns SET lat=39.438786, lng=-104.962075 WHERE state='CO' AND city_slug='sedalia';
UPDATE towns SET lat=39.034031, lng=-104.300210 WHERE state='CO' AND city_slug='calhan';
UPDATE towns SET lat=38.751130, lng=-104.716023 WHERE state='CO' AND city_slug='security-widefield';
UPDATE towns SET lat=39.542654, lng=-105.296307 WHERE state='CO' AND city_slug='aspen-park';
UPDATE towns SET lat=39.779075, lng=-105.057825 WHERE state='CO' AND city_slug='lakeside';
UPDATE towns SET lat=39.978763, lng=-105.844050 WHERE state='CO' AND city_slug='tabernash';
UPDATE towns SET lat=26.528334, lng=-80.080722 WHERE state='FL' AND city_slug='boynton-beach';
UPDATE towns SET lat=41.930124, lng=-73.996782 WHERE state='NY' AND city_slug='kingston';
