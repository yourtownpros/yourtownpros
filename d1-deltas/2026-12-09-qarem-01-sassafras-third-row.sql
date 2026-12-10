-- QA remainder 2026-12-09, item 3: the third Sassafras row.
-- american-restaurants/sassafras-american-eatery-denver is a no-data stub
-- of the same business as the indexed keeper
-- restaurants/sassafras-american-eatery-highlands-denver: identical street
-- address (3927 West 32nd Avenue, Denver, CO -- the keeper's address, and
-- the address the held Highlands dupe's coordinates sit on), no phone, no
-- rating, no reviews, no website, no hours, verified_fact_count=0. It still
-- surfaces in /api/typeahead because typeahead includes noindex rows.
-- Treatment mirrors the Dec 9 QA ship for the Highlands dupe
-- (2026-12-09-qafix-01-sassafras-dedupe.sql) and the Dec 7 dedupe sweep:
-- hold the loser, 301 its URL to the keeper. Holding also removes it from
-- typeahead, whose catalog query excludes publish_state='hold'.
UPDATE listings SET publish_state='hold' WHERE path='american-restaurants/sassafras-american-eatery-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('american-restaurants/sassafras-american-eatery-denver', 'restaurants/sassafras-american-eatery-highlands-denver', 301);
