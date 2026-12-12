-- Q9. Таблиця для дашборду Looker Studio: місяць × група тварин.
SELECT month,
       animal_group_main,
       animal_group,
       COUNT(*) AS intakes
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY month, animal_group_main, animal_group
ORDER BY month, intakes DESC;
