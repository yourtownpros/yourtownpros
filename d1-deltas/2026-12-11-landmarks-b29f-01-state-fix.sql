-- Batch 29 state-code fix (Dec 11 2026): the Lane C INSERTs for these two listings wrote the full state name into the state column; the renderer looks the state up by its 2 letter code, so both pages 404'd. Correct the codes.
UPDATE listings SET state = 'GA' WHERE slug = 'wilder-brigade-monument-chickamauga';
UPDATE listings SET state = 'NY' WHERE slug = 'brooklyn-war-memorial-new-york';
