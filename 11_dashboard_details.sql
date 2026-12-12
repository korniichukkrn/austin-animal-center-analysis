-- Q11. Таблиця для дашборду: вік, джерела надходження й стерилізація.
SELECT
  month,
  animal_group_main,
  CASE
    WHEN age_days IS NULL THEN 'Вік невідомий'
    WHEN age_days < 183   THEN 'Молоді (до 6 міс.)'
    ELSE 'Дорослі'
  END AS age_group,
  CASE
    WHEN `Source Name` IN ('Stray', 'ACO - Impound', 'Community Animal - Program',
                           'Owner Surrender', 'Returns', 'Agency', 'Ambulance')
      THEN `Source Name`
    ELSE 'Інші джерела'
  END AS source_group,
  COUNT(*) AS intakes,
  COUNTIF(CAST(IsPreviouslySpayedNeutered AS STRING) = 'true') AS spayed
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY month, animal_group_main, age_group, source_group
ORDER BY month, animal_group_main, age_group, source_group;
