-- Wave 1 dry run: dataset_version bump (renderer cache key). Re-stamp at ship time.
UPDATE meta SET value = '20261129T230720Z' WHERE key = 'dataset_version';
