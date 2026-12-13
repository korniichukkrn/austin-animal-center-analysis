-- V0. Очищений шар даних (VIEW): знімок до 30.11.2026, дата, місяць, групи, вік, стерилізація.
CREATE OR REPLACE VIEW `portfolio-516415.Intakes.intakes_clean` AS
WITH base AS (
  SELECT
    t.*,
    PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', t.`Source Date`) AS intake_ts,
    SAFE.PARSE_TIMESTAMP('%Y %b %d %I:%M:%S %p', CAST(t.`Date of Birth` AS STRING)) AS birth_ts
  FROM `portfolio-516415.Intakes.table1` AS t
)
SELECT
  b.* EXCEPT (birth_ts),
  FORMAT_TIMESTAMP('%Y-%m', b.intake_ts) AS month,
  CASE
    WHEN b.`Type` IN ('Cat', 'Kitten') THEN 'Cat'
    WHEN b.`Type` IN ('Dog', 'Puppy')  THEN 'Dog'
    WHEN b.`Type` IN ('Bird', 'Bird (wildlife)', 'Fowl') THEN 'Bird'
    WHEN b.`Type` IN ('Reptile', 'Reptile (Wildlife)')   THEN 'Reptile'
    WHEN b.`Type` IN ('Rabbit', 'Guinea Pig', 'Rodent', 'Ferret') THEN 'Small pet'
    WHEN b.`Type` IN ('Mammal', 'Marsupial') THEN 'Wild mammal'
    ELSE 'Other'
  END AS animal_group,
  CASE
    WHEN b.`Type` IN ('Cat', 'Kitten') THEN 'Cat'
    WHEN b.`Type` IN ('Dog', 'Puppy')  THEN 'Dog'
    WHEN b.`Type` IN ('Mammal', 'Marsupial', 'Bird (wildlife)', 'Reptile (Wildlife)') THEN 'Wildlife'
    ELSE 'Other pets'
  END AS animal_group_main,
  b.`Type` IN ('Mammal', 'Marsupial', 'Bird (wildlife)', 'Reptile (Wildlife)') AS is_wildlife,
  NULLIF(NULLIF(TRIM(b.`Name`), ''), 'Unknown') AS name_clean,
  (NULLIF(NULLIF(TRIM(b.`Name`), ''), 'Unknown') IS NOT NULL) AS has_name,
  CAST(b.IsPreviouslySpayedNeutered AS STRING) = 'true' AS is_spayed,
  CASE
    WHEN DATE_DIFF(DATE(b.intake_ts), DATE(b.birth_ts), DAY) >= 0
      THEN DATE_DIFF(DATE(b.intake_ts), DATE(b.birth_ts), DAY)
  END AS age_days
FROM base AS b
WHERE b.intake_ts < TIMESTAMP '2026-12-01';

-- V0-check. Скільки рядків і скільки з них мають вік.
SELECT COUNT(*) AS total_rows,
       COUNTIF(age_days IS NOT NULL) AS with_age
FROM `portfolio-516415.Intakes.intakes_clean`;
