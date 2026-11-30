-- Meta-only bump 20261130T155750Z: dataset_version refresh so every listing cache key (positive and negative)
-- re-keys at once. Diagnostic for the moved-listing 404s (limo, restaurants): under a brand-new
-- version the first request to those paths is a guaranteed fresh render.
UPDATE meta SET value = '20261130T155750Z' WHERE key = 'dataset_version';
