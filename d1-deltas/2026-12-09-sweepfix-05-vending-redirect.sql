-- Dec 9 2026 exhaustive sweep, finding P-1: /business/vending/ 404s. The
-- adapter change in this package hands business/vending to the renderer
-- as a redirect-only path (the how-it-works / business/dashboard
-- mechanism); this row sends it to the vending apply page, the same
-- target the business dashboard's Grow section links to.
INSERT INTO redirects (from_path, to_path, status) VALUES ('business/vending', 'business/vending/apply', 301);
