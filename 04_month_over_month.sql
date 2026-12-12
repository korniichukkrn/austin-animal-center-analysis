-- Q4. Як змінюється кількість надходжень порівняно з попереднім місяцем?
WITH m AS (
  SELECT month, COUNT(*) AS intakes
  FROM `portfolio-516415.Intakes.intakes_clean`
  GROUP BY month
)
SELECT month,
       intakes,
       LAG(intakes) OVER (ORDER BY month) AS prev_month,
       ROUND(100 * SAFE_DIVIDE(intakes - LAG(intakes) OVER (ORDER BY month),
                               LAG(intakes) OVER (ORDER BY month)), 1) AS mom_pct
FROM m
ORDER BY month;
