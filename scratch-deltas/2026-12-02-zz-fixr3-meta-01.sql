-- Pre-ship fixes round 3 Dec 2 2026: dataset_version bump (renderer cache key).

UPDATE meta SET value = '20261203T054425Z' WHERE key = 'dataset_version';
