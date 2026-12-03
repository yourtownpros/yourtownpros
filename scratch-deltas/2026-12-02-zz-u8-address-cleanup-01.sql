-- U8 cleanup for the staging scratch D1, Dec 2 2026 (round 2): the
-- same 18 address updates as migration group 10
-- (2026-12-02-migration-10-listings-address-01.sql), so staging and
-- the production package carry identical address data.
UPDATE "listings" SET "address" = '1650 N Raleigh St Unit 132' WHERE "path" = 'med-spas/a-higher-beauty-facial-boutique-denver';
UPDATE "listings" SET "address" = '2951 S Wadsworth Blvd' WHERE "path" = 'veterinary/animal-ark-veterinarian-clinic-lakewood';
UPDATE "listings" SET "address" = '3983 E 120th Ave' WHERE "path" = 'spas/a-tbu-massage-skin-spa-thornton';
UPDATE "listings" SET "address" = NULL WHERE "path" = 'hair-salons/length-and-co-pueblo';
UPDATE "listings" SET "address" = '1399 Terrace Ct, Jonesboro, AR 72401' WHERE "path" = 'electricians/springle-electric-jonesboro';
UPDATE "listings" SET "address" = '908 Main St Ste B110, Louisville' WHERE "path" = 'florists/river-walk-florist-louisville';
UPDATE "listings" SET "address" = '1494 Ash Ext, Blytheville, AR 72315' WHERE "path" = 'plumbers/aaa-plumbing-co-blytheville';
UPDATE "listings" SET "address" = '3650 S Federal Blvd Unit R' WHERE "path" = 'hair-salons/ashley-s-hair-studio-englewood';
UPDATE "listings" SET "address" = '151 S College Ave Ste J' WHERE "path" = 'tattoo/self-ink-flicted-studios-fort-collins';
UPDATE "listings" SET "address" = '1100 Miners Alley' WHERE "path" = 'entertainment-venues/miners-alley-playhouse-golden';
UPDATE "listings" SET "address" = '3336 Arapahoe Rd Unit B #208, Erie' WHERE "path" = 'electricians/eleven-eleven-electric-erie';
UPDATE "listings" SET "address" = '1927 Quest Dr, Erie' WHERE "path" = 'plumbers/colorado-green-plumbing-heating-and-cooling-erie';
UPDATE "listings" SET "address" = '16008 N County Rd 7, Wellington, CO' WHERE "path" = 'plumbers/rise-plumbing-and-heating-wellington';
UPDATE "listings" SET "address" = '2604 S Madison St, Jonesboro, AR 72401' WHERE "path" = 'pet-grooming/so-fetch-dog-spa-jonesboro';
UPDATE "listings" SET "address" = '18607 GVR Blvd Ste 100, Denver, CO 80249' WHERE "path" = 'hair-salons/el-camerino-hair-studio-denver';
UPDATE "listings" SET "address" = '200 E South Boulder Rd, Lafayette' WHERE "path" = 'tattoo/blu-bandit-lafayette';
UPDATE "listings" SET "address" = '4207 Main St, Timnath, CO' WHERE "path" = 'med-spas/g-spa-timnath';
UPDATE "listings" SET "address" = '001 Main St, Canon City, CO 81212' WHERE "path" = 'jewelry/justice-never-sleeps-keepsakes-canon-city';
