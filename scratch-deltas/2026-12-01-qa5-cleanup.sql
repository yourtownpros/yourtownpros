-- QA Pass 5 cleanup delta (scratch only). Generated Dec 1 2026 from the QA5 audit.
-- 1. category_towns backfill: rows for (trade,state,city) pairs that have gate-passing, non-lead-held listings.
INSERT OR IGNORE INTO category_towns (trade_slug, state_slug, city_slug)
SELECT DISTINCT l.trade_slug, s.state_slug, l.city_slug FROM listings l JOIN states s ON s.state = l.state
WHERE (publish_state IS NULL OR (publish_state = 'index' AND verified_fact_count >= 3)) AND l.path NOT IN ('pet-grooming/auntie-jens-pet-grooming-lakewood','jewelry/king-brothers-jewelers-thornton','massage/coco-massage-englewood','florists/floreria-flor-de-luna-federal-heights','painting/super-painting-lafayette','cleaners/mayfair-cleaners-centennial','handyman/centennial-ignition-switch-repair-and-replacement-centennial','bakeries-and-cafes/gargaros-italian-bakery-arvada','veterinary/aspen-park-vet-hospital-conifer','auto-repair/t-and-f-motorsports-hudson','barbers/city-barber-shop-and-color-parlor-brush','hair-salons/la-boheme-salon-and-boutique-alamosa','tattoo/sacred-pain-san-juan','plumbers/american-plumbing-and-heating-casper','auto-repair/cheyenne-auto-repair-and-services-cheyenne','tattoo/electric-tattoo-longmont','auto-repair/wheat-ridge-auto-service-wheat-ridge','pet-grooming/arks-pet-grooming-englewood','pet-grooming/the-hydrant-boulder');
-- 2. similar_pros: drop rows whose source or target listing no longer exists.
DELETE FROM similar_pros WHERE path NOT IN (SELECT path FROM listings) OR similar_path NOT IN (SELECT path FROM listings);
-- 3. hours_tz backfill from the listing's town timezone.
UPDATE listings SET hours_tz = (SELECT t.tz FROM towns t WHERE t.state = listings.state AND t.city_slug = listings.city_slug)
WHERE hours_json IS NOT NULL AND hours_json != '' AND (hours_tz IS NULL OR hours_tz = '')
AND EXISTS (SELECT 1 FROM towns t WHERE t.state = listings.state AND t.city_slug = listings.city_slug AND t.tz IS NOT NULL);
-- 4. pin_source honesty: a 'pin' flag with no coordinates is not a pin.
UPDATE listings SET pin_source = NULL WHERE pin_source = 'pin' AND (lat IS NULL OR lng IS NULL);
-- 5. website field: prose notes are not URLs.
UPDATE listings SET website = NULL WHERE path = 'cleaners/rays-laundry-and-cleaners-lake-charles' AND website = 'No';
UPDATE listings SET website = NULL WHERE path = 'florists/flowers-by-starks-florence' AND website = 'No';
UPDATE listings SET website = NULL WHERE path = 'painting/action-painting-pros-charlotte' AND website = 'No';
UPDATE listings SET website = NULL WHERE path = 'barbers/ab-barber-shop-and-salon-aurora' AND website = 'Facebook only';
UPDATE listings SET website = NULL WHERE path = 'barbers/az-s-barbershop-lakewood' AND website = 'Facebook only';
UPDATE listings SET website = NULL WHERE path = 'barbers/living-proof-barbershop-ltd-colorado-springs' AND website = 'no website found (Booksy only)';
UPDATE listings SET website = NULL WHERE path = 'lawn-and-landscaping/adame-landscaping-inc-denver' AND website = 'Facebook: adamelandscapinginc';
UPDATE listings SET website = NULL WHERE path = 'handyman/l-h-garage-door-fort-collins' AND website = 'no website found';
-- 6. truncated phone (9 digits) on one row.
UPDATE listings SET phone = NULL, phone_digits = NULL WHERE path = 'barbers/aks-barbershop-and-salon-studio-lone-tree' AND phone = '(709) 863-588';
-- 7. redirect chains collapsed to a single hop.
UPDATE redirects SET to_path = 'italian-restaurants/3-sons-italian-restaurant-bar-arvada' WHERE from_path = 'bakeries-and-cafes/3-sons-italian-restaurant-bar-arvada' AND to_path = 'restaurants/3-sons-italian-restaurant-bar-arvada';
UPDATE redirects SET to_path = 'breakfast-and-brunch/aroma-caf-lakewood' WHERE from_path = 'bakeries-and-cafes/aroma-caf-lakewood' AND to_path = 'restaurants/aroma-caf-lakewood';
UPDATE redirects SET to_path = 'breakfast-and-brunch/butters-mimosas-and-brunch-greeley' WHERE from_path = 'bakeries-and-cafes/butters-mimosas-and-brunch-greeley' AND to_path = 'restaurants/butters-mimosas-and-brunch-greeley';
UPDATE redirects SET to_path = 'breakfast-and-brunch/caf-miriam-city-park-denver' WHERE from_path = 'bakeries-and-cafes/caf-miriam-city-park-denver' AND to_path = 'restaurants/caf-miriam-city-park-denver';
UPDATE redirects SET to_path = 'breakfast-and-brunch/captains-table-greeley' WHERE from_path = 'bakeries-and-cafes/captains-table-greeley' AND to_path = 'restaurants/captains-table-greeley';
UPDATE redirects SET to_path = 'breakfast-and-brunch/castleview-cafe-castle-rock' WHERE from_path = 'bakeries-and-cafes/castleview-cafe-castle-rock' AND to_path = 'restaurants/castleview-cafe-castle-rock';
UPDATE redirects SET to_path = 'breakfast-and-brunch/college-cafe-durango' WHERE from_path = 'bakeries-and-cafes/college-cafe-durango' AND to_path = 'restaurants/college-cafe-durango';
UPDATE redirects SET to_path = 'diners/cutthroat-cafe-bailey' WHERE from_path = 'bakeries-and-cafes/cutthroat-cafe-bailey' AND to_path = 'restaurants/cutthroat-cafe-bailey';
UPDATE redirects SET to_path = 'delis-and-sandwich-shops/dubbel-dutch-denver' WHERE from_path = 'bakeries-and-cafes/dubbel-dutch-denver' AND to_path = 'restaurants/dubbel-dutch-denver';
UPDATE redirects SET to_path = 'breakfast-and-brunch/early-bird-restaurant-bradburn-village-westminster' WHERE from_path = 'bakeries-and-cafes/early-bird-restaurant-bradburn-village-westminster' AND to_path = 'restaurants/early-bird-restaurant-bradburn-village-westminster';
UPDATE redirects SET to_path = 'breakfast-and-brunch/el-ma-anero-thornton' WHERE from_path = 'bakeries-and-cafes/el-ma-anero-thornton' AND to_path = 'restaurants/el-ma-anero-thornton';
UPDATE redirects SET to_path = 'breakfast-and-brunch/epic-egg-greeley-10th-street-greeley' WHERE from_path = 'bakeries-and-cafes/epic-egg-greeley-10th-street-greeley' AND to_path = 'restaurants/epic-egg-greeley-10th-street-greeley';
UPDATE redirects SET to_path = 'breakfast-and-brunch/epic-egg-loveland-loveland' WHERE from_path = 'bakeries-and-cafes/epic-egg-loveland-loveland' AND to_path = 'restaurants/epic-egg-loveland-loveland';
UPDATE redirects SET to_path = 'breakfast-and-brunch/foolish-craigs-cafe-boulder' WHERE from_path = 'bakeries-and-cafes/foolish-craigs-cafe-boulder' AND to_path = 'restaurants/foolish-craigs-cafe-boulder';
UPDATE redirects SET to_path = 'italian-restaurants/grammy-s-goodies-wheat-ridge' WHERE from_path = 'bakeries-and-cafes/grammy-s-goodies-wheat-ridge' AND to_path = 'restaurants/grammy-s-goodies-wheat-ridge';
UPDATE redirects SET to_path = 'breakfast-and-brunch/home-cookin-cafe-arvada' WHERE from_path = 'bakeries-and-cafes/home-cookin-cafe-arvada' AND to_path = 'restaurants/home-cookin-cafe-arvada';
UPDATE redirects SET to_path = 'breakfast-and-brunch/home-cookin-cafe-louisville-louisville' WHERE from_path = 'bakeries-and-cafes/home-cookin-cafe-louisville-louisville' AND to_path = 'restaurants/home-cookin-cafe-louisville-louisville';
UPDATE redirects SET to_path = 'french-restaurants/jean-pierre-bakery-cafe-and-wine-bar-durango' WHERE from_path = 'bakeries-and-cafes/jean-pierre-bakery-cafe-and-wine-bar-durango' AND to_path = 'restaurants/jean-pierre-bakery-cafe-and-wine-bar-durango';
UPDATE redirects SET to_path = 'delis-and-sandwich-shops/jimmy-johns-montrose' WHERE from_path = 'bakeries-and-cafes/jimmy-johns-montrose' AND to_path = 'restaurants/jimmy-johns-montrose';
UPDATE redirects SET to_path = 'breakfast-and-brunch/lafayettes-creperie-greeley' WHERE from_path = 'bakeries-and-cafes/lafayettes-creperie-greeley' AND to_path = 'restaurants/lafayettes-creperie-greeley';
UPDATE redirects SET to_path = 'breakfast-and-brunch/le-peep-longmont' WHERE from_path = 'bakeries-and-cafes/le-peep-longmont' AND to_path = 'restaurants/le-peep-longmont';
UPDATE redirects SET to_path = 'breakfast-and-brunch/louis-cafe-golden' WHERE from_path = 'bakeries-and-cafes/louis-cafe-golden' AND to_path = 'restaurants/louis-cafe-golden';
UPDATE redirects SET to_path = 'breakfast-and-brunch/loveland-breakfast-club-loveland' WHERE from_path = 'bakeries-and-cafes/loveland-breakfast-club-loveland' AND to_path = 'restaurants/loveland-breakfast-club-loveland';
UPDATE redirects SET to_path = 'delis-and-sandwich-shops/mcalisters-deli-grand-junction' WHERE from_path = 'bakeries-and-cafes/mcalisters-deli-grand-junction' AND to_path = 'restaurants/mcalisters-deli-grand-junction';
UPDATE redirects SET to_path = 'breakfast-and-brunch/miyo-cafe-castle-rock' WHERE from_path = 'bakeries-and-cafes/miyo-cafe-castle-rock' AND to_path = 'restaurants/miyo-cafe-castle-rock';
UPDATE redirects SET to_path = 'breakfast-and-brunch/morning-story-arvada-arvada' WHERE from_path = 'bakeries-and-cafes/morning-story-arvada-arvada' AND to_path = 'restaurants/morning-story-arvada-arvada';
UPDATE redirects SET to_path = 'breakfast-and-brunch/mr-biscuits-bakery-wheat-ridge' WHERE from_path = 'bakeries-and-cafes/mr-biscuits-bakery-wheat-ridge' AND to_path = 'restaurants/mr-biscuits-bakery-wheat-ridge';
UPDATE redirects SET to_path = 'breakfast-and-brunch/pegasus-restaurant-castle-rock' WHERE from_path = 'bakeries-and-cafes/pegasus-restaurant-castle-rock' AND to_path = 'restaurants/pegasus-restaurant-castle-rock';
UPDATE redirects SET to_path = 'breakfast-and-brunch/ranch-restaurant-greeley' WHERE from_path = 'bakeries-and-cafes/ranch-restaurant-greeley' AND to_path = 'restaurants/ranch-restaurant-greeley';
UPDATE redirects SET to_path = 'italian-restaurants/randi-s-pizza-italian-restaurant-arvada' WHERE from_path = 'bakeries-and-cafes/randi-s-pizza-italian-restaurant-arvada' AND to_path = 'restaurants/randi-s-pizza-italian-restaurant-arvada';
UPDATE redirects SET to_path = 'breakfast-and-brunch/ray-s-corner-cafe-montrose' WHERE from_path = 'bakeries-and-cafes/ray-s-corner-cafe-montrose' AND to_path = 'restaurants/ray-s-corner-cafe-montrose';
UPDATE redirects SET to_path = 'breakfast-and-brunch/rise-breakfast-fort-collins' WHERE from_path = 'bakeries-and-cafes/rise-breakfast-fort-collins' AND to_path = 'restaurants/rise-breakfast-fort-collins';
UPDATE redirects SET to_path = 'breakfast-and-brunch/ruperts-at-the-edge-edgewater' WHERE from_path = 'bakeries-and-cafes/ruperts-at-the-edge-edgewater' AND to_path = 'restaurants/ruperts-at-the-edge-edgewater';
UPDATE redirects SET to_path = 'breakfast-and-brunch/ruperts-durango-durango' WHERE from_path = 'bakeries-and-cafes/ruperts-durango-durango' AND to_path = 'restaurants/ruperts-durango-durango';
UPDATE redirects SET to_path = 'breakfast-and-brunch/sunrise-sunset-wheat-ridge' WHERE from_path = 'bakeries-and-cafes/sunrise-sunset-wheat-ridge' AND to_path = 'restaurants/sunrise-sunset-wheat-ridge';
UPDATE redirects SET to_path = 'breakfast-and-brunch/tangerine-boulder-boulder' WHERE from_path = 'bakeries-and-cafes/tangerine-boulder-boulder' AND to_path = 'restaurants/tangerine-boulder-boulder';
UPDATE redirects SET to_path = 'breakfast-and-brunch/tangerine-lafayette-lafayette' WHERE from_path = 'bakeries-and-cafes/tangerine-lafayette-lafayette' AND to_path = 'restaurants/tangerine-lafayette-lafayette';
UPDATE redirects SET to_path = 'breakfast-and-brunch/tangerine-longmont-longmont' WHERE from_path = 'bakeries-and-cafes/tangerine-longmont-longmont' AND to_path = 'restaurants/tangerine-longmont-longmont';
UPDATE redirects SET to_path = 'breakfast-and-brunch/the-buff-restaurant-boulder' WHERE from_path = 'bakeries-and-cafes/the-buff-restaurant-boulder' AND to_path = 'restaurants/the-buff-restaurant-boulder';
UPDATE redirects SET to_path = 'breakfast-and-brunch/the-egg-kings-loveland' WHERE from_path = 'bakeries-and-cafes/the-egg-kings-loveland' AND to_path = 'restaurants/the-egg-kings-loveland';
UPDATE redirects SET to_path = 'breakfast-and-brunch/the-parkway-cafe-boulder' WHERE from_path = 'bakeries-and-cafes/the-parkway-cafe-boulder' AND to_path = 'restaurants/the-parkway-cafe-boulder';
UPDATE redirects SET to_path = 'delis-and-sandwich-shops/toms-deli-durango' WHERE from_path = 'bakeries-and-cafes/toms-deli-durango' AND to_path = 'restaurants/toms-deli-durango';
UPDATE redirects SET to_path = 'breakfast-and-brunch/walnut-cafe-boulder' WHERE from_path = 'bakeries-and-cafes/walnut-cafe-boulder' AND to_path = 'restaurants/walnut-cafe-boulder';
UPDATE redirects SET to_path = 'breakfast-and-brunch/zoes-coffee-westminster' WHERE from_path = 'bakeries-and-cafes/zoes-coffee-westminster' AND to_path = 'restaurants/zoes-coffee-westminster';
UPDATE redirects SET to_path = 'latin-american-restaurants/cloud-wine-monument' WHERE from_path = 'bars/cloud-wine-monument' AND to_path = 'restaurants/cloud-wine-monument';
UPDATE redirects SET to_path = 'pizzerias/esters-gold-s-marketplace-wheat-ridge' WHERE from_path = 'bars/esters-gold-s-marketplace-wheat-ridge' AND to_path = 'restaurants/esters-gold-s-marketplace-wheat-ridge';
UPDATE redirects SET to_path = 'latin-american-restaurants/heather-s-savory-pies-tapas-bar-basalt' WHERE from_path = 'bars/heather-s-savory-pies-tapas-bar-basalt' AND to_path = 'restaurants/heather-s-savory-pies-tapas-bar-basalt';
UPDATE redirects SET to_path = 'mexican-restaurants/ni-tuyo-denver' WHERE from_path = 'bars/ni-tuyo-denver' AND to_path = 'restaurants/ni-tuyo-denver';
UPDATE redirects SET to_path = 'burgers/owl-cigar-store-canon-city' WHERE from_path = 'bars/owl-cigar-store-canon-city' AND to_path = 'restaurants/owl-cigar-store-canon-city';
UPDATE redirects SET to_path = 'latin-american-restaurants/por-wine-house-louisville' WHERE from_path = 'bars/por-wine-house-louisville' AND to_path = 'restaurants/por-wine-house-louisville';
UPDATE redirects SET to_path = 'latin-american-restaurants/tempranillo-restaurant-basalt' WHERE from_path = 'bars/tempranillo-restaurant-basalt' AND to_path = 'restaurants/tempranillo-restaurant-basalt';
UPDATE redirects SET to_path = 'american-restaurants/strater-hotel-durango' WHERE from_path = 'hotels/strater-hotel-durango' AND to_path = 'restaurants/strater-hotel-durango';
UPDATE redirects SET to_path = 'american-restaurants/table-mountain-inn-golden' WHERE from_path = 'hotels/table-mountain-inn-golden' AND to_path = 'restaurants/table-mountain-inn-golden';
