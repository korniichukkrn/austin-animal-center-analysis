-- Q6. Яка частка тварин надходить уже стерилізованою?
SELECT animal_group,
       COUNT(*) AS animals,
       COUNTIF(CAST(IsPreviouslySpayedNeutered AS STRING) = 'true') AS spayed_neutered,
       ROUND(100 * COUNTIF(CAST(IsPreviouslySpayedNeutered AS STRING) = 'true') / COUNT(*), 1) AS share_pct
FROM `portfolio-516415.Intakes.intakes_clean`
GROUP BY animal_group
ORDER BY animals DESC;
