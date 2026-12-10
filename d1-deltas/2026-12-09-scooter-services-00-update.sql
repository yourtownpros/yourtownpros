-- Scooter Repair Florida (Dharma Micromobility) emailed Dec 7 2026 asking
-- to add service details to its two free listings (Miami + Hollywood).
-- services_json only: addresses, hours, websites and phones are unchanged.
-- Wording merges the business's own list into the site's lowercase-phrase
-- services format (the format both rows already use):
--   kept: electric scooter repair / e-bike repair / lithium battery repair
--         and replacement / brake service / diagnostics
--   "tire replacement" -> "tires and inner tubes" (business's fuller wording)
--   "motor and controller repair" -> "motor and controller troubleshooting"
--         (business's wording)
--   new: "battery and charger diagnostics" (charger diagnostics was not
--        represented before)
UPDATE "listings" SET "services_json" = '["electric scooter repair", "e-bike repair", "lithium battery repair and replacement", "tires and inner tubes", "brake service", "battery and charger diagnostics", "motor and controller troubleshooting", "diagnostics"]' WHERE "path" = 'scooter-and-e-bike-repair/scooter-repair-miami';
UPDATE "listings" SET "services_json" = '["electric scooter repair", "e-bike repair", "lithium battery repair and replacement", "tires and inner tubes", "brake service", "battery and charger diagnostics", "motor and controller troubleshooting", "diagnostics"]' WHERE "path" = 'scooter-and-e-bike-repair/scooter-repair-hollywood';
