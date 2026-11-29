-- Wave 1 dry run: schema extension (listings) + field_facts table.
ALTER TABLE listings ADD COLUMN entity_id TEXT;
ALTER TABLE listings ADD COLUMN reliability_score REAL;
ALTER TABLE listings ADD COLUMN content_hash TEXT;
ALTER TABLE listings ADD COLUMN conflict_count INTEGER;
ALTER TABLE listings ADD COLUMN publish_state TEXT;
ALTER TABLE listings ADD COLUMN license_status TEXT;
ALTER TABLE listings ADD COLUMN entity_status TEXT;
ALTER TABLE listings ADD COLUMN formed_date TEXT;
ALTER TABLE listings ADD COLUMN site_status TEXT;
ALTER TABLE listings ADD COLUMN verified_at TEXT;
ALTER TABLE listings ADD COLUMN legal_name TEXT;
ALTER TABLE listings ADD COLUMN entity_type TEXT;
ALTER TABLE listings ADD COLUMN verified_fact_count INTEGER;
CREATE TABLE field_facts (entity_id TEXT NOT NULL, field TEXT NOT NULL, value TEXT, source TEXT NOT NULL, tier TEXT NOT NULL, source_ref TEXT, observed_at TEXT, confidence REAL, PRIMARY KEY (entity_id, field, source_ref));
