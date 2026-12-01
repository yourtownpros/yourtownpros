-- Wave v3 staging (2026-11-30): the two approved psilocybin
-- recategorizations, each with its 301. Vivid Minds Cafe moves from
-- bakeries-and-cafes, The Fix Recovery Therapy from med-spas, both to
-- psilocybin-healing-centers (registered in file 01). publish_state is
-- deliberately NOT changed. STAGING ONLY.
UPDATE listings SET path = 'psilocybin-healing-centers/vivid-minds-cafe-denver', trade_slug = 'psilocybin-healing-centers' WHERE path = 'bakeries-and-cafes/vivid-minds-cafe-denver';
INSERT INTO redirects (from_path, to_path, status) VALUES ('bakeries-and-cafes/vivid-minds-cafe-denver', 'psilocybin-healing-centers/vivid-minds-cafe-denver', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
UPDATE listings SET path = 'psilocybin-healing-centers/the-fix-recovery-therapy-aspen', trade_slug = 'psilocybin-healing-centers' WHERE path = 'med-spas/the-fix-recovery-therapy-aspen';
INSERT INTO redirects (from_path, to_path, status) VALUES ('med-spas/the-fix-recovery-therapy-aspen', 'psilocybin-healing-centers/the-fix-recovery-therapy-aspen', 301) ON CONFLICT (from_path) DO UPDATE SET to_path = excluded.to_path, status = excluded.status;
