-- Q14. Через які канали тварини надходять повторно?
WITH x AS (
  SELECT `Source Name`,
         ROW_NUMBER() OVER (PARTITION BY `Animal ID` ORDER BY intake_ts) AS nth
  FROM `portfolio-516415.Intakes.intakes_clean`
)
SELECT `Source Name`,
       COUNT(*) AS repeat_intakes,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM x
WHERE nth > 1
GROUP BY `Source Name`
ORDER BY repeat_intakes DESC;
