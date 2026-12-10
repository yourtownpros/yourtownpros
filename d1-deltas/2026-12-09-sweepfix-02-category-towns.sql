-- Dec 9 2026 exhaustive sweep, finding L-1 (part 2): three town pages 404
-- because the (trade, state, city) row is missing from category_towns
-- although the listings exist and are index-eligible and the towns row
-- exists (the trade-state hub, which does not consult category_towns,
-- links all three). Counts from the Dec 6 export: dance-studios Englewood
-- 2 listings (1 with verified_fact_count >= 3), nails Dacono 1 listing
-- (vfc >= 3), photographers Erie 5 listings (1 with vfc >= 3).
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('dance-studios', 'colorado', 'englewood');
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('nails', 'colorado', 'dacono');
INSERT INTO category_towns (trade_slug, state_slug, city_slug) VALUES ('photographers', 'colorado', 'erie');
