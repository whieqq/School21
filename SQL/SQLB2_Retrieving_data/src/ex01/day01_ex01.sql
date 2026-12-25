(SELECT p.name AS object_name
FROM person p
ORDER BY 1)
UNION ALL 
(SELECT m.pizza_name AS object_name
FROM menu m
ORDER BY 1);