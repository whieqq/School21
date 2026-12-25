WITH orders AS (SELECT DISTINCT po.menu_id
            FROM person p
            JOIN person_order po ON p.id = po.person_id
            WHERE name IN ('Anna', 'Denis'))

SELECT m.pizza_name, piz.name as pizzeria_name
FROM menu m
JOIN orders o ON o.menu_id = m.id
JOIN pizzeria piz ON piz.id = m.pizzeria_id
ORDER BY 1, 2;