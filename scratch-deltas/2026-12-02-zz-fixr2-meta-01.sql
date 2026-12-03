-- Pre-ship fixes round 2 Dec 2 2026: dataset_version bump (renderer cache key).

UPDATE meta SET value = '20261203T053501Z' WHERE key = 'dataset_version';
