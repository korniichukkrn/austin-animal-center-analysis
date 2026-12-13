-- Q8. Наскільки повні дані? Пропуски та заглушки в імені й породі.
SELECT COUNT(*)                                       AS total_rows,
       COUNTIF(`Name` IS NULL)                        AS name_null,
       COUNTIF(TRIM(`Name`) = 'Unknown')              AS name_unknown,
       COUNTIF(NOT has_name)                          AS no_name_total,
       ROUND(100 * COUNTIF(NOT has_name) / COUNT(*), 1) AS no_name_pct,
       COUNTIF(`Primary Breed` IS NULL)                       AS breed_null,
       COUNTIF(STARTS_WITH(TRIM(`Primary Breed`), 'Unknown')) AS breed_unknown
FROM `portfolio-516415.Intakes.intakes_clean`;

-- Q8b. У яких джерелах надходження найчастіше немає імені?
SELECT `Source Name`,
       COUNT(*) AS intakes,
       ROUND(100 * COUNTIF(NOT has_name) / COUNT(*), 1) AS no_name_pct
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY `Source Name`
HAVING COUNT(*) >= 100
ORDER BY no_name_pct DESC;

-- Q8c. Чи є записи тієї самої тварини з інтервалом менше доби (ймовірні дублікати)?
WITH g AS (
  SELECT `Animal ID`, intake_ts, `Source Name`,
         TIMESTAMP_DIFF(intake_ts,
           LAG(intake_ts) OVER (PARTITION BY `Animal ID` ORDER BY intake_ts),
           HOUR) AS hours_since_prev
  FROM `portfolio-516415.Intakes.intakes_clean`
)
SELECT *
FROM g
WHERE hours_since_prev < 24
ORDER BY `Animal ID`, intake_ts;

-- Q8d. Наскільки заповнене поле стану здоров'я при надходженні?
SELECT `Intake Health Condition`,
       COUNT(*) AS intakes,
       COUNTIF(animal_group_main = 'Wildlife') AS wildlife
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY `Intake Health Condition`
ORDER BY intakes DESC;
