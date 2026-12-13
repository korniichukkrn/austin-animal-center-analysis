-- Q3. Скільки тварин надходить щомісяця?
SELECT month,
       COUNT(*) AS intakes
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY month
ORDER BY month;
