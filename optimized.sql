USE pawbase;

DROP INDEX idx_owners ON owners;
DROP INDEX idx_pets ON pets;
DROP INDEX idx_pets_vet ON pets;
DROP INDEX idx_vets ON vets;

CREATE INDEX idx_owners ON owners(is_good_person, name, owner_id);
    # creating an index on every column in owners, because it's the main table
CREATE INDEX idx_pets ON pets(owner_id);    # creating 2 id indexes so
CREATE INDEX idx_pets_vet ON pets(vet_id);  # joins will execute faster
CREATE INDEX idx_vets ON vets(doctor_type); # and filtering will be more optimized


EXPLAIN ANALYZE
WITH owner_pets AS (    # changed subselect to a cte
    SELECT p_sub.owner_id, COUNT(*) as total_pet_count
    FROM pets p_sub
    GROUP BY owner_id)

SELECT o.name AS owner_name, p.name AS pet_name,
    (SELECT total_pet_count
    FROM owner_pets     # using cte
    WHERE owner_pets.owner_id = o.owner_id)

FROM owners o USE INDEX (idx_owners) # using hints
JOIN pets p USE INDEX (idx_pets) ON o.owner_id = p.owner_id
JOIN vets v ON p.vet_id = v.vet_id

WHERE
    o.name LIKE '%a%' # this filter is the most time-consuming
    AND p.animal = 'dog'
    AND v.doctor_type = 'surgery'
    AND o.is_good_person = 'Good'

ORDER BY o.name;