-- Batch A (2026-11-30): move the already-live martial-arts listings
-- into the martial-arts trade. Population: source-category verified
-- rows (the wave pool passed into fitness by Lane W1 when no
-- martial-arts trade existed, plus V4 snapshot rows in the decided
-- T1 category set), each re-verified in the post-car-detailing D1
-- state. Wave 1 move pattern: UPDATE path + trade_slug, plus a 301
-- redirect from the old path.
-- publish_state is deliberately NOT changed: these listings are already
-- live and a category correction must not demote or promote a page.
-- The noindex-entry rule governs new listings entering the directory,
-- not corrections to live ones (restaurants precedent).

UPDATE listings SET path = 'martial-arts/aikido-of-the-san-juans-pagosa-springs', trade_slug = 'martial-arts' WHERE path = 'fitness/aikido-of-the-san-juans-pagosa-springs';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/aikido-of-the-san-juans-pagosa-springs', 'martial-arts/aikido-of-the-san-juans-pagosa-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/forge-pagosa-pagosa-springs', trade_slug = 'martial-arts' WHERE path = 'fitness/forge-pagosa-pagosa-springs';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/forge-pagosa-pagosa-springs', 'martial-arts/forge-pagosa-pagosa-springs', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/human-harmonies-wheat-ridge-denver', trade_slug = 'martial-arts' WHERE path = 'fitness/human-harmonies-wheat-ridge-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/human-harmonies-wheat-ridge-denver', 'martial-arts/human-harmonies-wheat-ridge-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/iwa-dojo-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/iwa-dojo-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/iwa-dojo-broomfield', 'martial-arts/iwa-dojo-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/jubera-brazilian-jiu-jitsu-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/jubera-brazilian-jiu-jitsu-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/jubera-brazilian-jiu-jitsu-broomfield', 'martial-arts/jubera-brazilian-jiu-jitsu-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/pai-lum-white-dragon-martial-arts-thornton', trade_slug = 'martial-arts' WHERE path = 'fitness/pai-lum-white-dragon-martial-arts-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/pai-lum-white-dragon-martial-arts-thornton', 'martial-arts/pai-lum-white-dragon-martial-arts-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/pancrase-mma-academy-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/pancrase-mma-academy-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/pancrase-mma-academy-broomfield', 'martial-arts/pancrase-mma-academy-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/rocky-mountain-martial-arts-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/rocky-mountain-martial-arts-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/rocky-mountain-martial-arts-broomfield', 'martial-arts/rocky-mountain-martial-arts-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/sereff-taekwon-do-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/sereff-taekwon-do-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/sereff-taekwon-do-broomfield', 'martial-arts/sereff-taekwon-do-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/universal-taekwondo-thornton', trade_slug = 'martial-arts' WHERE path = 'fitness/universal-taekwondo-thornton';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/universal-taekwondo-thornton', 'martial-arts/universal-taekwondo-thornton', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'martial-arts/zingano-brazilian-jiu-jitsu-and-muay-thai-broomfield', trade_slug = 'martial-arts' WHERE path = 'fitness/zingano-brazilian-jiu-jitsu-and-muay-thai-broomfield';
INSERT INTO redirects (from_path, to_path, status) VALUES ('fitness/zingano-brazilian-jiu-jitsu-and-muay-thai-broomfield', 'martial-arts/zingano-brazilian-jiu-jitsu-and-muay-thai-broomfield', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
