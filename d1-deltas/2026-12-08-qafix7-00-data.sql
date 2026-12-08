-- QA fix 7 (Dec 8, 2026): merge the mangled-slug duplicate town
-- 'Cañon City' (ca-on-city, 13 listings) into 'Canon City'
-- (canon-city, 356 listings). The 6 category_towns triples under
-- ca-on-city all already exist under canon-city.
UPDATE listings SET city = 'Canon City', city_slug = 'canon-city' WHERE city_slug = 'ca-on-city' AND state_slug = 'colorado';
DELETE FROM category_towns WHERE city_slug = 'ca-on-city';
