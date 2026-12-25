SELECT m.pizza_name, piz.name as pizzeria_name, m.price
FROM menu m
JOIN pizzeria piz ON piz.id = m.pizzeria_id
WHERE pizza_name IN ('mushroom pizza', 'pepperoni pizza')
ORDER BY 1, 2;