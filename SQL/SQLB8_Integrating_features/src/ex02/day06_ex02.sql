-- Напиши SQL-запрос, который возвращает список заказов с фактической стоимостью и стоимостью
-- с примененной скидкой для каждого клиента в соответствующей пиццерии.
-- Отсортируй результаты по имени клиента и названию пиццы.

-- name	pizza_name	price	discount_price	pizzeria_name

SELECT p.name,
       m.pizza_name,
       m.price,
       (m.price - m.price * pd.discount / 100)::float AS discount_price,
       piz.name AS pizzeria_name
FROM person_order po
JOIN menu m ON m.id = po.menu_id
JOIN person p ON p.id = po.person_id
JOIN person_discounts pd ON p.id = pd.person_id
     AND pd.pizzeria_id = m.pizzeria_id
JOIN pizzeria piz ON piz.id = pd.pizzeria_id
ORDER BY 1, 2;