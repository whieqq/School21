SELECT m.pizza_name
FROM menu m
INTERSECT
SELECT m2.pizza_name
FROM menu m2
ORDER BY pizza_name DESC;