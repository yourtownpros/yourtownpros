-- Wave 2026-12-01 (v6) follow-up: Ace Pest Control merge, per Robert's ruling
-- Dec 1, 2026 after the verification call (Ace's number is answered as Whitmore
-- Pest and Wildlife Control; Ace no longer operates under its own name).
-- Ace's page is gone: listing removed, 301 to Whitmore's Denver listing.
-- STAGING ONLY.
DELETE FROM similar_pros WHERE path = 'pest-control/ace-pest-control-inc-denver' OR similar_path = 'pest-control/ace-pest-control-inc-denver';
DELETE FROM field_facts WHERE entity_id = '20211235024';
DELETE FROM listings WHERE path = 'pest-control/ace-pest-control-inc-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('pest-control/ace-pest-control-inc-denver', 'pest-control/whitmore-pest-and-wildlife-control-of-denver-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
