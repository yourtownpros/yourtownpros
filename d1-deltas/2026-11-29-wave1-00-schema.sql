-- No-op replacement (Dec 10 2026): the original Nov 29 wave1 schema DDL is already live in production D1; a truncated ledger read caused the apply path to re-run it and fail on collisions, blocking later deltas. Original content preserved in git history.
SELECT 1;
