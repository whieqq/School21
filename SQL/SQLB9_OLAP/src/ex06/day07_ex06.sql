-- Напиши SQL-запрос, который возвращает для каждой пиццерии:
-- общее количество заказов,
-- среднюю цену,
-- максимальную цену
-- и минимальную цену на проданные пиццы.
-- Результат должен быть отсортирован по названию пиццерии. 
-- Округли среднюю цену до двух знаков после запятой.

SELECT piz.name,
       COUNT(po.id) AS count_of_orders,
       TRIM_SCALE(ROUND(AVG(m.price), 2)) AS average_price,
       MAX(m.price) AS max_price,
       MIN(m.price) AS min_price
FROM person_order po
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria piz ON piz.id = m.pizzeria_id
GROUP BY piz.name
ORDER BY 1;