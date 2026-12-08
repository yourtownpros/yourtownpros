-- AI Foot Reflexology tombstone (Robert, Dec 7, 2026): the business
-- is CLOSED and its production row was deleted Dec 7. This held row
-- flags it in the data so no future import, enrichment pass, or
-- dedupe can silently revive it. Phone is deliberately EMPTY:
-- (469) 678-5088 belongs to CheerLand McKinney alone and must
-- never be attached to this business or to any listing at
-- 1521 N Custer Rd. Successor at the address: High Five Massage,
-- (469) 927-6466. Guard file:
-- rankly-plan/corrections/2026-12-07-ai-foot-reflexology-phone.md
INSERT OR IGNORE INTO listings (path, trade_slug, slug, name, city, state, state_slug, city_slug, address, lat, lng, publish_state, indexable, verified_fact_count)
VALUES ('med-spas/ai-foot-reflexology-mckinney', 'med-spas', 'ai-foot-reflexology-mckinney', 'AI Foot Reflexology', 'McKinney', 'TX', 'texas', 'mckinney', '1521 N Custer Rd #2300, McKinney, TX 75071', 33.216604638655, -96.732906244848, 'hold', 0, 0);
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T061302Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
