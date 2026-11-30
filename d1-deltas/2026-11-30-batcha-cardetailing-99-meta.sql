-- Batch A car-detailing: dataset_version bump (renderer cache key).
-- RE-STAMP at push time with the ship timestamp (Lane W4 precedent);
-- the stamp below is the build-time placeholder.
UPDATE meta SET value = '20261130T204500Z' WHERE key = 'dataset_version';
