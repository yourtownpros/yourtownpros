-- No-op replacement (Dec 11 2026): the original 2026-12-02-migration-11-featured-facts-01.sql is non-idempotent; its content is already live from the Dec 2 migration. A truncated ledger read re-applies it and it fails, blocking later deltas (batch 47 run 48887357202). Replaced with a no-op so it ledgers cleanly. Original preserved in git history.
SELECT 1;
