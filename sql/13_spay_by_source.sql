-- Q13. Чи залежить частка вже стерилізованих дорослих котів від каналу надходження?
SELECT `Source Name` = 'Community Animal - Program' AS community_program,
       COUNT(*) AS adult_cats,
       COUNTIF(is_spayed) AS spayed,
       ROUND(100 * COUNTIF(is_spayed) / COUNT(*), 1) AS spayed_pct
FROM `portfolio-516415.Intakes.intakes_clean`
WHERE animal_group = 'Cat' AND age_days >= 183
GROUP BY community_program;

-- Q13b. Які тварини надходять через Community Animal - Program?
SELECT animal_group,
       COUNT(*) AS intakes
FROM `portfolio-516415.Intakes.intakes_clean`
WHERE `Source Name` = 'Community Animal - Program'
GROUP BY animal_group;
