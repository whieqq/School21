-- Напиши SQL-запрос, который вернет список пиццерий, которые посещал Андрей, но из которых он не делал заказов.
-- Результат должен быть отсортирован по названию пиццерии.

SELECT piz.name AS pizzeria_name
FROM pizzeria piz
JOIN person_visits pv ON pv.pizzeria_id = piz.id
JOIN person p ON p.id = pv.person_id
WHERE p.name = 'Andrey'

EXCEPT 

SELECT piz.name AS pizzeria_name
FROM pizzeria piz
JOIN menu m ON m.pizzeria_id = piz.id
JOIN person_order po ON po.menu_id = m.id
JOIN person p ON p.id = po.person_id
WHERE p.name = 'Andrey'
ORDER BY 1;