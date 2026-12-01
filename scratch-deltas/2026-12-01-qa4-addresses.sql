-- QA Pass 4 (Dec 1 2026): seven addresses carry appended conflict notes
-- ("Birdeye lists ...") from the compiled-list pipeline. Five keep the
-- row's own address with the note stripped; two have no clean value in
-- hand (two candidates each) and are nulled pending the owner's call.
UPDATE listings SET address = '10911 Irma Dr' WHERE path = 'auto-repair/jackson-s-automotive-services-northglenn' AND address = '10911 Irma Dr (Birdeye lists Thornton)';
UPDATE listings SET address = '7500 S University Blvd Ste 111' WHERE path = 'barbers/cutters-den-centennial' AND address = '7500 S University Blvd Ste 111 (Birdeye lists 7470 Ste C)';
UPDATE listings SET address = '8601 W Cross Dr Unit F6' WHERE path = 'cleaners/speedy-cleaners-littleton' AND address = '8601 W Cross Dr Unit F6 (Birdeye lists city as Denver)';
UPDATE listings SET address = NULL WHERE path = 'hair-salons/length-and-co-pueblo' AND address = 'Birdeye lists 520 N Main St; directories list 3019 W Northern Ave';
UPDATE listings SET address = '7625 W Hampden Ave Unit 9' WHERE path = 'pet-grooming/johanna-s-professional-pet-grooming-lakewood' AND address = '7625 W Hampden Ave Unit 9; Birdeye lists city as Denver';
UPDATE listings SET address = '5455 W 38th Ave Unit E' WHERE path = 'med-spas/styles-reyna-s-salon-wheat-ridge' AND address = '5455 W 38th Ave Unit E (Birdeye lists city as Denver)';
UPDATE listings SET address = NULL WHERE path = 'auto-repair/kg-motorsports-greeley' AND address = 'Birdeye lists 2433 W 12th St; a newer listing shows 205 Catalonia Ave';
UPDATE meta SET value = '20261201T084500Z' WHERE key = 'dataset_version';
