USE pawbase;

EXPLAIN ANALYZE
SELECT
    o.name AS owner_name,
    p.name AS pet_name,

    (SELECT COUNT(*)
     FROM pets p_sub
     WHERE p_sub.owner_id = o.owner_id) AS total_pet_count
FROM
    owners o
JOIN
    pets p ON o.owner_id = p.owner_id
JOIN
    vets v ON p.vet_id = v.vet_id
WHERE
    o.name LIKE '%a%'

    AND o.is_good_person = 'Good'
    AND p.animal = 'dog'
    AND v.doctor_type = 'surgery'

ORDER BY
    o.name;