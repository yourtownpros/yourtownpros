-- No-op replacement (Dec 11 2026): the original 2026-11-29-wave1-10-limo.sql is non-idempotent against current live state and fails re-apply when the truncated ledger retries it (batch 42 run 48846668882). Its content is already live from the original Nov 29 apply. Original preserved in git history.
SELECT 1;
