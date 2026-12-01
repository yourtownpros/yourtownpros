-- Wave v3 staging: dataset_version bump (renderer cache key).
-- PLACEHOLDER stamp: the real stamp is set at load time with the load
-- timestamp (Batch A precedent); do not load this literal value.
UPDATE meta SET value = '20261201T014305Z' WHERE key = 'dataset_version';
