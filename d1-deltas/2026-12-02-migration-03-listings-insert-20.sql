-- No-op replacement (Dec 10 2026): the original Dec 2 migration inserts are already live in production D1; re-applying them on a truncated ledger read collides on existing rows and blocks later deltas. Content preserved in git history at the original commit.
SELECT 1;
