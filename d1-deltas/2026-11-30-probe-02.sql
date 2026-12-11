-- No-op replacement (Dec 11 2026): the original 2026-11-30-probe-02.sql is non-idempotent; its content is already live from the original Nov 30 migration. A truncated ledger read re-applies it and it fails, blocking later deltas (batch 44 run 48864474406). Replaced with a no-op so it ledgers cleanly. Original preserved in git history.
SELECT 1;
