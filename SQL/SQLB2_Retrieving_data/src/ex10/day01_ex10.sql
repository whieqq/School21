SELECT p.name AS person_name, 
             m.pizza_name AS pizza_name, 
             piz.name AS pizzeria_name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria piz ON piz.id = m.pizzeria_id 
ORDER BY 1, 2, 3;