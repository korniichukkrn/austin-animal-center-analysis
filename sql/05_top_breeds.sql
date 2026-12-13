-- Q5. Топ-3 породи серед котів і собак.
WITH breeds AS (
  SELECT animal_group, `Primary Breed`, COUNT(*) AS intakes
  FROM `portfolio-516415.Intakes.intakes_clean`
  WHERE animal_group IN ('Cat', 'Dog')
  GROUP BY animal_group, `Primary Breed`
),
ranked AS (
  SELECT *, RANK() OVER (PARTITION BY animal_group ORDER BY intakes DESC) AS rnk
  FROM breeds
)
SELECT animal_group, rnk, `Primary Breed`, intakes
FROM ranked
WHERE rnk <= 3
ORDER BY animal_group, rnk;
