-- Cuisine split: dataset_version bump (renderer cache key).
-- RE-STAMP at push time with the ship timestamp (Batch A precedent);
-- the stamp below is the build-time placeholder.
UPDATE meta SET value = '20261201T010950Z' WHERE key = 'dataset_version';
