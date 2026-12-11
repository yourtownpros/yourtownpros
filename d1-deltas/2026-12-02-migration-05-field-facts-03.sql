-- No-op replacement (Dec 11 2026): the original 2026-12-02 migration-05 field-facts insert file is not idempotent on re-apply (UNIQUE collisions when the truncated-ledger read re-applies it). Its rows are already in D1 from the original apply. This placeholder ledgers the filename so later deltas can apply. Original content preserved in git history.
SELECT 1;
