-- Wait 17 follow-up (Nov 29, 2026): hide the outbound website link on
-- Retrospect Coffee Bar (Houston, TX). Its domain retrospectcoffeebar.com
-- was flagged hijacked to an Indonesian gambling site during the Nov 29
-- Slot 2 Texas extraction (both passes); all extracted fields stayed
-- Unverified. The listing stays live under the deletion pause; this flips
-- show_website_link only, self-guarded on the path AND a non-null website.
UPDATE listings SET show_website_link = 0 WHERE path = 'bakeries-and-cafes/retrospect-coffee-bar-houston' AND website IS NOT NULL;
