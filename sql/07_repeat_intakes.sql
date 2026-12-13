-- Q7. Чи повертаються тварини в притулок повторно? Підсумкова метрика.
WITH per_animal AS (
  SELECT `Animal ID`, COUNT(*) AS n
  FROM `portfolio-516415.Intakes.intakes_clean`
  GROUP BY `Animal ID`
)
SELECT COUNT(*)                                  AS unique_animals,
       COUNTIF(n > 1)                            AS repeat_animals,
       ROUND(100 * COUNTIF(n > 1) / COUNT(*), 1) AS repeat_pct,
       COUNTIF(n = 2) AS twice, COUNTIF(n = 3) AS three_times,
       COUNTIF(n = 4) AS four_times, COUNTIF(n >= 5) AS five_plus
FROM per_animal;

-- Q7b. Тварини з найбільшою кількістю надходжень.
SELECT `Animal ID`, COUNT(*) AS intakes
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY `Animal ID`
HAVING COUNT(*) > 1
ORDER BY intakes DESC
LIMIT 20;
