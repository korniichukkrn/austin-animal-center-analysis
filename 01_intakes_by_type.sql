-- Q1. Які тварини надходять у притулок найчастіше?
SELECT animal_group,
       COUNT(*) AS intakes,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY animal_group
ORDER BY intakes DESC;
