-- Q10. Чи створюють сезонність котів кошенята? Молоді (до 6 міс.) і дорослі коти по місяцях.
SELECT month,
       COUNTIF(age_days < 183)  AS young_cats,
       COUNTIF(age_days >= 183) AS adult_cats,
       COUNTIF(age_days < 183 AND `Type` = 'Kitten') AS recorded_as_kitten
FROM `portfolio-516415.Intakes.intakes_clean`
WHERE animal_group = 'Cat'
GROUP BY month
ORDER BY month;
