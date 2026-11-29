-- Bench 2-listing chunk 2 D1 delta (Nov 29, 2026): bench listings for the
-- new Colorado town pages. Upserts only; no schema changes.
-- Website-link flip: 53 rows whose website
-- survived the adapter suppression rules get show_website_link = 1.
-- Each UPDATE is self-guarded on the path AND a non-null website.

UPDATE listings SET show_website_link = 1 WHERE path = 'architects/savage-architecture-inc-frisco' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'architects/stais-architecture-interiors-frisco' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'barbers/anthony-s-barber-shop-fort-morgan' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'barbers/got-your-6-barber-lounge-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'barbers/green-street-barbershop-buena-vista' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'bars/doc-holliday-s-saloon-and-restaurant-glenwood-springs' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'bookstores/once-upon-a-trapeze-bookstore-buena-vista' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'cleaners/butterfield-s-carpet-cleaning-buena-vista' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'cleaners/carried-away-cleaning-buena-vista' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'concrete-contractors/ml2-construction-llc-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'concrete-contractors/wicked-outlaw-construction-llc-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'dance-studios/northeastern-dance-academy-sterling' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'electricians/blake-electric-llc-fort-morgan' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'flooring/creative-floors-edwards' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'flooring/handcrafted-carpets-carbondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'florists/bella-rosa-floral-design-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'florists/lady-sunshine-edwards' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'florists/wednesday-bouquet-pagosa-springs' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'home-builders/proset-construction-inc-montrose' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'home-builders/sullivan-construction-montrose' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'hvac/kittredge-heating-and-cooling-evergreen' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'lawn-and-landscaping/proper-stewardship-year-round-property-care-pagosa-springs' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'locksmiths/high-alpine-products-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'locksmiths/the-lock-shop-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'med-spas/elevated-wellness-aesthetics-conifer' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'med-spas/rejuvenation-med-spa-and-laser-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'med-spas/salt-day-spa-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'med-spas/simply-you-med-spa-and-wellness-center-conifer' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'optometrists/underwood-eye-care-cortez' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'optometrists/woodland-vision-source-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'painting/paint-man-edwards' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'painting/statewide-painting-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'paving-and-asphalt/1oak-paving-seal-coating-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'paving-and-asphalt/cm-asphalt-durango' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'paving-and-asphalt/planet-paving-services-llc-durango' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'paving-and-asphalt/steel-city-blacktop-inc-pueblo-west' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'pest-control/defense-pest-control-llc-rifle' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'pet-boarding/skyline-ranch-and-kennels-carbondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'pet-boarding/the-barnyard-pet-ranch-carbondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'pet-grooming/pawlished-pet-salon-pagosa-springs' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'roofing/campbell-clark-roofing-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'roofing/dayhoff-construction-fort-morgan' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'roofing/ready-roofer-lamar' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'roofing/trout-roofing-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'towing/aaa-rupp-s-truck-trailer-repair-lamar' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'tree-service/above-the-clouds-trees-llc-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'tree-service/evergreen-tree-service-llc-woodland-park' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'tree-service/highlands-tree-co-carbondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'tree-service/old-growth-tree-service-roaring-fork-valley-carbondale' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'tree-service/terra-firma-forestry-salida' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'veterinary/alpine-veterinary-hospital-alamosa' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'veterinary/mountain-shadows-animal-hospital-salida' AND website IS NOT NULL;
UPDATE listings SET show_website_link = 1 WHERE path = 'veterinary/slv-spay-and-neuter-alliance-alamosa' AND website IS NOT NULL;
