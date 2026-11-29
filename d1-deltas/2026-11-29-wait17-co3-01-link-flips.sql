-- Wait #17 (approved Nov 28 2026): hide outbound website links on two newly
-- confirmed hijacked listings found by WS1 Colorado chunk 3 extraction.
-- Listings stay live under the deletion pause; only the link flips off.
UPDATE listings SET show_website_link = 0 WHERE path = 'tattoo/thick-as-thieves-denver';
UPDATE listings SET show_website_link = 0 WHERE path = 'nails/topcity-nails-and-spa-centennial';
