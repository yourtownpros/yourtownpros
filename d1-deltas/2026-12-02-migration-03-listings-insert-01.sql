-- No-op replacement (Dec 10 2026): this Dec 2 migration INSERT file was already applied; a truncated ledger read caused the apply workflow to re-run it and fail on duplicate rows, blocking later files. Replaced with a no-op so it ledgers cleanly.
SELECT 1;
