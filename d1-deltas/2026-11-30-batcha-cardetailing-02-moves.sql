-- Batch A (2026-11-30): move the already-live car-detailing listings
-- into the car-detailing trade. Population: source-category verified
-- rows (wave veto pool categories resolved live, plus V4 snapshot rows
-- in the decided T1 category set), each re-verified in the post-wave
-- D1 state after the restaurants deltas. Wave 1 move pattern: UPDATE
-- path + trade_slug, plus a 301 redirect from the old path.
-- publish_state is deliberately NOT changed: these listings are already
-- live and a category correction must not demote or promote a page.
-- The noindex-entry rule governs new listings entering the directory,
-- not corrections to live ones (restaurants precedent).

UPDATE listings SET path = 'car-detailing/advanced-clear-mask-broomfield', trade_slug = 'car-detailing' WHERE path = 'auto-repair/advanced-clear-mask-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/advanced-clear-mask-broomfield', 'car-detailing/advanced-clear-mask-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/amaya-s-auto-detailing-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/amaya-s-auto-detailing-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/amaya-s-auto-detailing-thornton', 'car-detailing/amaya-s-auto-detailing-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/boosted-auto-lab-northglenn', trade_slug = 'car-detailing' WHERE path = 'auto-repair/boosted-auto-lab-northglenn';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/boosted-auto-lab-northglenn', 'car-detailing/boosted-auto-lab-northglenn', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/chakascustomz-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/chakascustomz-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/chakascustomz-thornton', 'car-detailing/chakascustomz-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/cjs-mobile-detailing-pueblo', trade_slug = 'car-detailing' WHERE path = 'auto-repair/cjs-mobile-detailing-pueblo';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/cjs-mobile-detailing-pueblo', 'car-detailing/cjs-mobile-detailing-pueblo', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/clean-slate-auto-detail-wellington', trade_slug = 'car-detailing' WHERE path = 'auto-repair/clean-slate-auto-detail-wellington';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/clean-slate-auto-detail-wellington', 'car-detailing/clean-slate-auto-detail-wellington', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/crisp-auto-spa-ltd-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/crisp-auto-spa-ltd-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/crisp-auto-spa-ltd-thornton', 'car-detailing/crisp-auto-spa-ltd-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/delta-detailing-co-westminster', trade_slug = 'car-detailing' WHERE path = 'auto-repair/delta-detailing-co-westminster';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/delta-detailing-co-westminster', 'car-detailing/delta-detailing-co-westminster', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/dent-motion-broomfield', trade_slug = 'car-detailing' WHERE path = 'auto-repair/dent-motion-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/dent-motion-broomfield', 'car-detailing/dent-motion-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/detail-driven-llc-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/detail-driven-llc-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/detail-driven-llc-thornton', 'car-detailing/detail-driven-llc-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/detail-dynamics-castle-pines', trade_slug = 'car-detailing' WHERE path = 'auto-repair/detail-dynamics-castle-pines';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/detail-dynamics-castle-pines', 'car-detailing/detail-dynamics-castle-pines', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/detail-lab-erie', trade_slug = 'car-detailing' WHERE path = 'auto-repair/detail-lab-erie';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/detail-lab-erie', 'car-detailing/detail-lab-erie', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/detail-pro-5280-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/detail-pro-5280-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/detail-pro-5280-thornton', 'car-detailing/detail-pro-5280-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/dirty-detailers-llc-bayfield', trade_slug = 'car-detailing' WHERE path = 'auto-repair/dirty-detailers-llc-bayfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/dirty-detailers-llc-bayfield', 'car-detailing/dirty-detailers-llc-bayfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/driscoll-detailing-milliken', trade_slug = 'car-detailing' WHERE path = 'auto-repair/driscoll-detailing-milliken';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/driscoll-detailing-milliken', 'car-detailing/driscoll-detailing-milliken', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/euro-mile-high-5280-mobile-detail-lone-tree', trade_slug = 'car-detailing' WHERE path = 'auto-repair/euro-mile-high-5280-mobile-detail-lone-tree';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/euro-mile-high-5280-mobile-detail-lone-tree', 'car-detailing/euro-mile-high-5280-mobile-detail-lone-tree', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/jesse-s-elite-auto-detail-body-work-johnstown', trade_slug = 'car-detailing' WHERE path = 'auto-repair/jesse-s-elite-auto-detail-body-work-johnstown';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/jesse-s-elite-auto-detail-body-work-johnstown', 'car-detailing/jesse-s-elite-auto-detail-body-work-johnstown', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/john-may-custom-paint-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/john-may-custom-paint-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/john-may-custom-paint-thornton', 'car-detailing/john-may-custom-paint-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/kats-auto-spa-keenesburg', trade_slug = 'car-detailing' WHERE path = 'auto-repair/kats-auto-spa-keenesburg';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/kats-auto-spa-keenesburg', 'car-detailing/kats-auto-spa-keenesburg', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/life-like-designs-llc-rifle', trade_slug = 'car-detailing' WHERE path = 'auto-repair/life-like-designs-llc-rifle';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/life-like-designs-llc-rifle', 'car-detailing/life-like-designs-llc-rifle', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/marque-luxury-detailing-arvada', trade_slug = 'car-detailing' WHERE path = 'auto-repair/marque-luxury-detailing-arvada';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/marque-luxury-detailing-arvada', 'car-detailing/marque-luxury-detailing-arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/mile-high-detailing-elizabeth', trade_slug = 'car-detailing' WHERE path = 'auto-repair/mile-high-detailing-elizabeth';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/mile-high-detailing-elizabeth', 'car-detailing/mile-high-detailing-elizabeth', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/mirror-shine-by-antman-erie', trade_slug = 'car-detailing' WHERE path = 'auto-repair/mirror-shine-by-antman-erie';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/mirror-shine-by-antman-erie', 'car-detailing/mirror-shine-by-antman-erie', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/obsidian-detailers-johnstown', trade_slug = 'car-detailing' WHERE path = 'auto-repair/obsidian-detailers-johnstown';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/obsidian-detailers-johnstown', 'car-detailing/obsidian-detailers-johnstown', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/over-the-top-auto-detail-fort-collins', trade_slug = 'car-detailing' WHERE path = 'auto-repair/over-the-top-auto-detail-fort-collins';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/over-the-top-auto-detail-fort-collins', 'car-detailing/over-the-top-auto-detail-fort-collins', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/overland-detailing-llc-englewood', trade_slug = 'car-detailing' WHERE path = 'auto-repair/overland-detailing-llc-englewood';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/overland-detailing-llc-englewood', 'car-detailing/overland-detailing-llc-englewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/paul-s-detailing-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/paul-s-detailing-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/paul-s-detailing-thornton', 'car-detailing/paul-s-detailing-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/peppermint-locusts-detail-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/peppermint-locusts-detail-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/peppermint-locusts-detail-thornton', 'car-detailing/peppermint-locusts-detail-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/polished-auto-styling-broomfield', trade_slug = 'car-detailing' WHERE path = 'auto-repair/polished-auto-styling-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/polished-auto-styling-broomfield', 'car-detailing/polished-auto-styling-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/quick-shine-auto-spa-dacono', trade_slug = 'car-detailing' WHERE path = 'auto-repair/quick-shine-auto-spa-dacono';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/quick-shine-auto-spa-dacono', 'car-detailing/quick-shine-auto-spa-dacono', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/revival-detailing-castle-pines', trade_slug = 'car-detailing' WHERE path = 'auto-repair/revival-detailing-castle-pines';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/revival-detailing-castle-pines', 'car-detailing/revival-detailing-castle-pines', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/rifle-detailing-rifle', trade_slug = 'car-detailing' WHERE path = 'auto-repair/rifle-detailing-rifle';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/rifle-detailing-rifle', 'car-detailing/rifle-detailing-rifle', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/roush-detailing-milliken', trade_slug = 'car-detailing' WHERE path = 'auto-repair/roush-detailing-milliken';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/roush-detailing-milliken', 'car-detailing/roush-detailing-milliken', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/royal-gorge-mobile-detailing-canon-city', trade_slug = 'car-detailing' WHERE path = 'auto-repair/royal-gorge-mobile-detailing-canon-city';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/royal-gorge-mobile-detailing-canon-city', 'car-detailing/royal-gorge-mobile-detailing-canon-city', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/sevyn-star-mobile-detail-wellington', trade_slug = 'car-detailing' WHERE path = 'auto-repair/sevyn-star-mobile-detail-wellington';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/sevyn-star-mobile-detail-wellington', 'car-detailing/sevyn-star-mobile-detail-wellington', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/show-shine-detail-windsor', trade_slug = 'car-detailing' WHERE path = 'auto-repair/show-shine-detail-windsor';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/show-shine-detail-windsor', 'car-detailing/show-shine-detail-windsor', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/special-editions-auto-detail-lakewood', trade_slug = 'car-detailing' WHERE path = 'auto-repair/special-editions-auto-detail-lakewood';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/special-editions-auto-detail-lakewood', 'car-detailing/special-editions-auto-detail-lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/starlight-car-care-lakewood', trade_slug = 'car-detailing' WHERE path = 'auto-repair/starlight-car-care-lakewood';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/starlight-car-care-lakewood', 'car-detailing/starlight-car-care-lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/striker-auto-detailing-thornton', trade_slug = 'car-detailing' WHERE path = 'auto-repair/striker-auto-detailing-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/striker-auto-detailing-thornton', 'car-detailing/striker-auto-detailing-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/tba-spray-detailing-erie', trade_slug = 'car-detailing' WHERE path = 'auto-repair/tba-spray-detailing-erie';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/tba-spray-detailing-erie', 'car-detailing/tba-spray-detailing-erie', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/the-detail-lab-johnstown', trade_slug = 'car-detailing' WHERE path = 'auto-repair/the-detail-lab-johnstown';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/the-detail-lab-johnstown', 'car-detailing/the-detail-lab-johnstown', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/the-detail-shoppe-sterling', trade_slug = 'car-detailing' WHERE path = 'auto-repair/the-detail-shoppe-sterling';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/the-detail-shoppe-sterling', 'car-detailing/the-detail-shoppe-sterling', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/two-roses-high-end-performance-mobile-detailing-llc-severance', trade_slug = 'car-detailing' WHERE path = 'auto-repair/two-roses-high-end-performance-mobile-detailing-llc-severance';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/two-roses-high-end-performance-mobile-detailing-llc-severance', 'car-detailing/two-roses-high-end-performance-mobile-detailing-llc-severance', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'car-detailing/workman-tint-wraps-castle-pines', trade_slug = 'car-detailing' WHERE path = 'auto-repair/workman-tint-wraps-castle-pines';
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/workman-tint-wraps-castle-pines', 'car-detailing/workman-tint-wraps-castle-pines', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
