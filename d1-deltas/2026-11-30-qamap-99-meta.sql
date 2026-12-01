-- QA fix pass 2026-11-30: dataset_version bump so listing renders re-key after the lochrs town-coords fallback ship.
UPDATE meta SET value = '20261201T003907Z' WHERE key = 'dataset_version';
