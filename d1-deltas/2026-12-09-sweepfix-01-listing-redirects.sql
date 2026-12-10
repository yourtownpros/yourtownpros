-- Dec 9 2026 exhaustive sweep, finding L-1 (part 1): five listing URLs
-- linked from subcategory pages are Dec 7 dedupe-sweep losers held in
-- production (they 404). Each keeper below was verified live (HTTP 200)
-- on Dec 10 2026. Same statement shape as dedupe-01-redirects.sql.
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/caliber-collision-broomfield', 'auto-repair/caliber-collision-broomfield-2', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('auto-repair/auto-body-and-detail-glenwood-springs', 'auto-repair/auto-body-and-detail-glenwood-springs-2', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('bars/the-elm-denver-2', 'bars/the-elm-denver', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('dentists/inspire-orthodontics-littleton-3', 'dentists/inspire-orthodontics-littleton-2', 301);
INSERT INTO redirects (from_path, to_path, status) VALUES ('restaurants/el-tapat-o-mexican-grand-junction-2', 'restaurants/el-tapat-o-mexican-grand-junction', 301);
