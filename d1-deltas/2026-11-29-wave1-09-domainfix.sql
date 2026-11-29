-- Wave 1 addendum: Lane V gambling-takeover domains; blank the website fields, listings stay (Robert approved Nov 29).
UPDATE listings SET website = NULL, website_domain = NULL, show_website_link = 0 WHERE path = 'florists/carol-lynn-s-flowers-greeley';
UPDATE listings SET website = NULL, website_domain = NULL, show_website_link = 0 WHERE path = 'nails/topcity-nails-and-spa-centennial';
UPDATE listings SET website = NULL, website_domain = NULL, show_website_link = 0 WHERE path = 'website-design/5-down-web-designs-greeley';
