-- No-op replacement (Dec 11 2026): the original 2026-11-30-probe-01.sql is non-idempotent; its content is already live. A truncated ledger read re-applies it and it fails, blocking later deltas (run 48896363587). Replaced with a no-op so it ledgers cleanly. Original preserved in git history.
SELECT 1;
