-- Q12. Таблиця для дашборду: скільки тварин надходило 1, 2, 3, 4 і 5+ разів, за групами.
WITH per_animal AS (
  SELECT
    `Animal ID`,
    ANY_VALUE(animal_group_main) AS animal_group_main,
    COUNT(*) AS n,
    COUNTIF(`Source Name` = 'Returns') > 0 AS has_return
  FROM `portfolio-516415.Intakes.intakes_clean`
  GROUP BY `Animal ID`
)
SELECT
  n AS intakes_per_animal,
  CASE n WHEN 1 THEN '1 раз' WHEN 2 THEN '2 рази' WHEN 3 THEN '3 рази'
         WHEN 4 THEN '4 рази' ELSE '5+ разів' END AS times_label,
  animal_group_main,
  has_return,
  COUNT(*) AS animals
FROM per_animal
GROUP BY intakes_per_animal, times_label, animal_group_main, has_return
ORDER BY intakes_per_animal, animal_group_main;
