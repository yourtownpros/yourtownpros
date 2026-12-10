-- Dec 9 2026 exhaustive sweep, finding R-1: 27 redirects rows send every
-- /restaurants/colorado/<town>/ page to the geo town hub, dropping the
-- trade context. The rows are cuisine-split leftovers: all 27 towns are
-- registered in category_towns for restaurants/colorado and carry live
-- restaurants listings (5 to 1,087 per town in the Dec 6 export), and the
-- sitemap (built from category_towns) lists these URLs. Deleting the rows
-- lets renderCategory serve the town pages like every other trade. The
-- other 54 restaurants/* redirect rows (listing-level moves) are untouched.
DELETE FROM redirects WHERE from_path IN ('restaurants/colorado/arvada','restaurants/colorado/bailey','restaurants/colorado/basalt','restaurants/colorado/boulder','restaurants/colorado/canon-city','restaurants/colorado/castle-rock','restaurants/colorado/commerce-city','restaurants/colorado/denver','restaurants/colorado/durango','restaurants/colorado/edgewater','restaurants/colorado/fort-collins','restaurants/colorado/glenwood-springs','restaurants/colorado/golden','restaurants/colorado/grand-junction','restaurants/colorado/greeley','restaurants/colorado/lafayette','restaurants/colorado/lakewood','restaurants/colorado/littleton','restaurants/colorado/longmont','restaurants/colorado/louisville','restaurants/colorado/loveland','restaurants/colorado/montrose','restaurants/colorado/monument','restaurants/colorado/steamboat-springs','restaurants/colorado/thornton','restaurants/colorado/westminster','restaurants/colorado/wheat-ridge');
