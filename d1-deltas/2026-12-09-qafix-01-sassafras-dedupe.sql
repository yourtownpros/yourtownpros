-- Dec 9 2026: QA finding M3. Sassafras American Eatery, Highlands exists
-- twice: the restaurants copy is the indexed keeper (publish_state='index',
-- indexable=1, verified_fact_count=3, address on file, 2,318 reviews); the
-- american-restaurants copy is a noindex leftover from the trade fold
-- (publish_state='noindex', indexable=0, verified_fact_count=0, no address)
-- but still surfaces in /api/typeahead, so the business is suggested twice.
-- Resolution mirrors the Dec 7 dedupe sweep (dedupe-00-holds.sql +
-- dedupe-01-redirects.sql): hold the loser, 301 its URL to the keeper.
UPDATE listings SET publish_state='hold' WHERE path='american-restaurants/sassafras-american-eatery-highlands-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('american-restaurants/sassafras-american-eatery-highlands-denver', 'restaurants/sassafras-american-eatery-highlands-denver', 301);
