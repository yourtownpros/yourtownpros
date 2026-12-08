-- Dec 8 2026: the Restaurants trade is live (271 indexed listings) and the
-- rebuilt nav links to /restaurants/; remove the pre-launch redirect that
-- bounced the hub to /categories/ so the hub renders.
DELETE FROM redirects WHERE from_path = 'restaurants';
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T182528Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
