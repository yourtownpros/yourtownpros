-- Indexable-flag alignment, SAFE subset only (Dec 7, 2026).
-- The robots rule is: noindex when indexable=0 OR gateState=noindex.
-- Rows whose gate already says noindex/hold render noindex today;
-- zeroing their flag changes nothing live and makes the flag a
-- faithful cache of the gate. The reverse set (gate=index, flag=0,
-- ~1,140 rows incl. item-109 candidates) is NOT touched: flipping
-- those would index listings that are noindex today.
UPDATE listings SET indexable = 0 WHERE indexable = 1 AND (
  publish_state IN ('hold', 'noindex')
  OR (publish_state IS NOT NULL AND verified_fact_count < 3)
);
INSERT INTO meta (key, value) VALUES ('dataset_version', '20261208T061312Z') ON CONFLICT (key) DO UPDATE SET value = excluded.value;
