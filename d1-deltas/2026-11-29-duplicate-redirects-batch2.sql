-- Duplicate redirect batch 2 (approved by Robert, Nov 29, 2026).
-- 42 NEW duplicate listing pages -> 301 to their keeper listing, via the D1
-- redirects table (renderer lookupRedirect, functions/_renderer.mjs).
-- Pairing source: Lane K golden name+town pair scan (dup-pairs-uncovered.json),
-- verified against golden record by record by Lane S (both paths exist,
-- keeper reviews >= duplicate reviews, same town, 42/42).
-- Excluded: the Family Vision Care Lakewood pair (Robert's separate FVC ruling).
-- Note: auto-repair/the-import-mechanics-denver-2 was already redirected in
-- batch 1 (S-20, pair 101); its upsert below repeats the identical row and is
-- an idempotent no-op, kept so this file matches the batch 2 map 1:1.
-- One statement per row. Meta dataset_version bump is the LAST statement:
-- the renderer cache key includes dataset_version, and the cache check runs
-- ahead of the redirect lookup, so the version must flip in the same ship or
-- cached renders of the duplicate pages shadow the new redirects.
-- STAGED 20261129T202619Z. CHARLES: re-stamp the dataset_version value below to the
-- actual push time (UTC, format YYYYMMDDTHHMMSSZ) before pushing; any value
-- that differs from the live one works, equality is the only failure mode.

INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/blue-chip-welding-llc-loveland-2', 'auto-repair/blue-chip-welding-llc-loveland', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/goodding-performance-and-ultimate-coatings-fort-collins-2', 'auto-repair/goodding-performance-and-ultimate-coatings-fort-collins', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/mobile-mechanical-services-colorado-springs-2', 'auto-repair/mobile-mechanical-services-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/precision-finish-colorado-springs-2', 'auto-repair/precision-finish-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/the-import-mechanics-denver-2', 'auto-repair/the-import-mechanics-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('bars/trinity-brewing-co-colorado-springs-2', 'bars/trinity-brewing-co-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('chiropractors/align-loveland-2', 'chiropractors/align-loveland', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('chiropractors/hasse-family-chiropractic-lakewood-2', 'chiropractors/hasse-family-chiropractic-lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('chiropractors/mountain-view-pain-center-aurora-2', 'chiropractors/mountain-view-pain-center-aurora', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('chiropractors/our-tribe-center-for-well-being-arvada-2', 'chiropractors/our-tribe-center-for-well-being-arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('cleaners/a1-red-carpet-cleaning-denver-denver-2', 'cleaners/a1-red-carpet-cleaning-denver-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('cleaners/specialty-cleaning-services-inc-denver-2', 'cleaners/specialty-cleaning-services-inc-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('dentists/dr-sarah-j-meyer-dds-centennial-2', 'dentists/dr-sarah-j-meyer-dds-centennial', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('dentists/lincoln-center-dental-centennial-2', 'dentists/lincoln-center-dental-centennial', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('dentists/thomas-w-ready-pc-pueblo-2', 'dentists/thomas-w-ready-pc-pueblo', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('electricians/loos-electric-greeley-2', 'electricians/loos-electric-greeley', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('flooring/engrain-hardwood-flooring-denver-2', 'flooring/engrain-hardwood-flooring-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('florists/chapel-hills-florist-colorado-springs-2', 'florists/chapel-hills-florist-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('handyman/vigil-s-handyman-services-denver', 'handyman/vigils-handyman-services-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('hvac/e3-service-group-arvada-2', 'hvac/e3-service-group-arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('hvac/high-energy-services-llc-aurora-2', 'hvac/high-energy-services-llc-aurora', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('lawn-and-landscaping/a-1-sprinkler-services-repair-installations-colorado-springs', 'lawn-and-landscaping/a-1-sprinkler-services-repair-and-installations-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('lawn-and-landscaping/best-ways-services-llc-denver-2', 'lawn-and-landscaping/best-ways-services-llc-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('lawn-and-landscaping/gator-aerating-sprinkler-thornton', 'lawn-and-landscaping/gator-aerating-and-sprinkler-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('lawn-and-landscaping/rm-lawnmower-small-engine-repair-arvada', 'lawn-and-landscaping/rm-lawnmower-and-small-engine-repair-arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('lawn-and-landscaping/vision-recycled-aggregate-pueblo-2', 'lawn-and-landscaping/vision-recycled-aggregate-pueblo', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('massage/lavender-medical-beauty-spa-centennial', 'massage/lavender-medical-and-beauty-spa-centennial', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/advanced-aesthetics-of-northern-colorado-med-spa-fort-collins-2', 'spas/advanced-aesthetics-of-northern-colorado-med-spa-fort-collins', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/bare-necessities-laser-clinic-littleton-2', 'med-spas/bare-necessities-laser-clinic-littleton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/boulder-cannabis-massage-boulder-2', 'med-spas/boulder-cannabis-massage-boulder', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/couple-massage-lakewood-2', 'med-spas/couple-massage-lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/renew-medical-aesthetics-loveland-2', 'med-spas/renew-medical-aesthetics-loveland', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/renu-laser-aesthetics-colorado-springs-2', 'med-spas/renu-laser-aesthetics-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/skin-perfect-aesthetics-and-wellness-colorado-springs-2', 'med-spas/skin-perfect-aesthetics-and-wellness-colorado-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('movers/denver-1-movers-moving-denver', 'movers/denver-1-movers-and-moving-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('movers/lamb-transports-centennial-2', 'movers/lamb-transports-centennial', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('optometrists/la-familia-eye-clinic-brighton-2', 'optometrists/la-familia-eye-clinic-brighton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('painting/mally-painting-and-home-restoration-llc-longmont-2', 'painting/mally-painting-and-home-restoration-llc-longmont', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('pest-control/heat-pro-fort-collins-bed-bug-exterminator-fort-collins-2', 'pest-control/heat-pro-fort-collins-bed-bug-exterminator-fort-collins', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('pet-boarding/fetch-pet-care-castle-rock-castle-rock-2', 'pet-boarding/fetch-pet-care-castle-rock-castle-rock', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('roofing/colorado-thermal-coatings-inc-arvada-2', 'roofing/colorado-thermal-coatings-inc-arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('spas/mon-cheri-spa-denver-2', 'spas/mon-cheri-spa-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T202619Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
