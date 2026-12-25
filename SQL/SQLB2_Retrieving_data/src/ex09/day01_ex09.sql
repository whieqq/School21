SELECT piz.name
FROM pizzeria piz
WHERE piz.id NOT IN (SELECT DISTINCT pv.pizzeria_id 
                     FROM person_visits pv);

SELECT piz.name
FROM pizzeria piz
WHERE  NOT EXISTS (SELECT 1 
                   FROM person_visits pv
                   WHERE piz.id = pv.pizzeria_id);