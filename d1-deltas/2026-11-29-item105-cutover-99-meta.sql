-- Item 105 cutover dataset version bump: forces the renderer cache to
-- re-key after the cutover Function copy lands. Apply ONLY after the
-- functions/_renderer.mjs copy from this package is live on main.

INSERT INTO meta (key, value) VALUES ('dataset_version', '20261129T115043Z')
ON CONFLICT(key) DO UPDATE SET value = excluded.value;
