-- Q2. Через які канали тварини потрапляють у притулок?
SELECT `Source Name`,
       COUNT(*) AS intakes,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY `Source Name`
ORDER BY intakes DESC;
