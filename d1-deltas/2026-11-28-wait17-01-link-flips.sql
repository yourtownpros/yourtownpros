-- Wait 17 D1 delta (Nov 28, 2026): hide outbound website links on confirmed
-- hijacked/gambling domains (Nov 26 live-business audit, section (c): 81 listings
-- confirmed on two independent passes; 19 still had the link switched on).
-- Listings stay live under the deletion pause; this flips show_website_link only.
-- Each UPDATE is self-guarded on the path AND a non-null website.

UPDATE listings SET show_website_link = 0 WHERE path = 'bars/big-shots-pub-muncie' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'bakeries-and-cafes/blue-moon-bakery-and-cafe-tulsa' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'handyman/bob-davis-chimney-gastonia' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'florists/colonial-designs-louisville' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'dentists/dr-bamidele-j-apapa-dds-dayton' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'hair-salons/electric-sun-and-day-spa-fernley' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'chiropractors/kukurin-chiropractic-avondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'nails/lumi-nail-inc-bronx' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'nails/market-common-nail-spa-myrtle-beach' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'tree-service/mr-tree-and-lawn-service-gainesville' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'nails/nail-today-cary' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'chiropractors/nutritional-and-wellness-complex-lafayette' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'optometrists/pepelea-family-eye-care-murfreesboro' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'pest-control/quality-1st-pest-solutions-puyallup' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'bakeries-and-cafes/ranch-restaurant-greeley' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'hair-salons/rockin-and-roller-salon-wilmington' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'pawn-shops/salt-city-pawn-hutchinson' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'auto-repair/uncle-bobs-auto-and-truck-repair-farmington' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 0 WHERE path = 'fitness/yogacentric-clifton' AND website IS NOT NULL;
