-- Cuisine split (2026-11-30): redirects for the retired restaurants
-- category pages, per the approved redirect plan. The hub goes to the A-Z
-- categories page, the state page to the Colorado hub, and each of the 27
-- city pages to its town hub where one exists (26 do; Bailey does not and
-- goes to the Colorado hub). Targets verified present at main 4321cf1f.
-- These 301s fire only once the 29 restaurants statics are retired in the
-- same ship (the statics shadow the redirects table); the deletion list
-- ships separately and is flagged SHIP-WITH-SPLIT ONLY.
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants', 'categories', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado', 'colorado', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/arvada', 'colorado/arvada', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/bailey', 'colorado', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/basalt', 'colorado/basalt', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/boulder', 'colorado/boulder', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/canon-city', 'colorado/canon-city', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/castle-rock', 'colorado/castle-rock', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/commerce-city', 'colorado/commerce-city', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/denver', 'colorado/denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/durango', 'colorado/durango', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/edgewater', 'colorado/edgewater', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/fort-collins', 'colorado/fort-collins', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/glenwood-springs', 'colorado/glenwood-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/golden', 'colorado/golden', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/grand-junction', 'colorado/grand-junction', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/greeley', 'colorado/greeley', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/lafayette', 'colorado/lafayette', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/lakewood', 'colorado/lakewood', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/littleton', 'colorado/littleton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/longmont', 'colorado/longmont', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/louisville', 'colorado/louisville', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/loveland', 'colorado/loveland', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/montrose', 'colorado/montrose', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/monument', 'colorado/monument', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/steamboat-springs', 'colorado/steamboat-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/thornton', 'colorado/thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/westminster', 'colorado/westminster', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/colorado/wheat-ridge', 'colorado/wheat-ridge', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
