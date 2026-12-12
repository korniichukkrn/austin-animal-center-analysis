-- V0. Очищений шар даних (VIEW): розбір дати, місяць, групування типів, вік.
CREATE OR REPLACE VIEW `portfolio-516415.Intakes.intakes_clean` AS
SELECT
  t.*,
  PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', t.`Source Date`) AS intake_ts,
  FORMAT_TIMESTAMP('%Y-%m', PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', t.`Source Date`)) AS month,
  CASE
    WHEN t.`Type` IN ('Cat', 'Kitten') THEN 'Cat'
    WHEN t.`Type` IN ('Dog', 'Puppy')  THEN 'Dog'
    WHEN t.`Type` IN ('Bird', 'Bird (wildlife)', 'Fowl') THEN 'Bird'
    WHEN t.`Type` IN ('Reptile', 'Reptile (Wildlife)')   THEN 'Reptile'
    WHEN t.`Type` IN ('Rabbit', 'Guinea Pig', 'Rodent', 'Ferret') THEN 'Small pet'
    WHEN t.`Type` IN ('Mammal', 'Marsupial') THEN 'Wild mammal'
    ELSE 'Other'
  END AS animal_group,
  CASE
    WHEN t.`Type` IN ('Cat', 'Kitten') THEN 'Cat'
    WHEN t.`Type` IN ('Dog', 'Puppy')  THEN 'Dog'
    WHEN t.`Type` IN ('Mammal', 'Marsupial', 'Bird (wildlife)', 'Reptile (Wildlife)') THEN 'Wildlife'
    ELSE 'Other pets'
  END AS animal_group_main,
  t.`Type` IN ('Mammal', 'Marsupial', 'Bird (wildlife)', 'Reptile (Wildlife)') AS is_wildlife,
  NULLIF(NULLIF(TRIM(t.`Name`), ''), 'Unknown') AS name_clean,
  (NULLIF(NULLIF(TRIM(t.`Name`), ''), 'Unknown') IS NOT NULL) AS has_name,
  DATE_DIFF(
    DATE(PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', t.`Source Date`)),
    DATE(SAFE.PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', CAST(t.`Date of Birth` AS STRING))),
    DAY) AS age_days
FROM `portfolio-516415.Intakes.table1` AS t;

-- V0-check. Чи порахувався вік: скільки рядків мають age_days.
SELECT COUNT(*) AS total_rows,
       COUNTIF(age_days IS NOT NULL) AS with_age
FROM `portfolio-516415.Intakes.intakes_clean`;
