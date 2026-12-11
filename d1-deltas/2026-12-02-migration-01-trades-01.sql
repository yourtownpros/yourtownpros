-- No-op replacement (Dec 11 2026): the original 2026-12-02-migration-01-trades-01.sql is a Dec 2 migration file whose content is already live in D1 from the original migration; it is not idempotent, so when a truncated ledger read makes the apply workflow re-run it, it fails and blocks every later delta (migration-01-trades-01 failed run 48818236678). Original preserved in git history.
SELECT 1;
