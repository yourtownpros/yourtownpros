-- Wave 2026-12-01 (v6) follow-up: Whitmore Pest & Wildlife Control of Denver,
-- proof of life HIGH, per Robert's ruling Dec 1, 2026. The Dec 1 verification
-- call to Ace Pest Control's number (303) 934-3099 was answered as Whitmore
-- Pest and Wildlife Control, and the person who answered confirmed Ace no
-- longer operates under its own name. A phone_call fact counts as proof of
-- open under D-019; tier A is the high mark. STAGING ONLY.
INSERT INTO field_facts (entity_id, field, value, source, tier, source_ref, observed_at, confidence) VALUES ('co-16918616', 'proof_of_life', 'Phone answered as Whitmore Pest and Wildlife Control on 2026-12-01 and confirmed operating; called on Ace Pest Control number (303) 934-3099, answered as Whitmore.', 'phone_call', 'A', 'phone-call-2026-12-01-ace-whitmore', '2026-12-01', 1.0) ON CONFLICT (entity_id, field, source_ref) DO UPDATE SET value = excluded.value, tier = excluded.tier, observed_at = excluded.observed_at, confidence = excluded.confidence;
UPDATE listings SET verified_at = '2026-12-01' WHERE path = 'pest-control/whitmore-pest-and-wildlife-control-of-denver-denver';
