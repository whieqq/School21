-- Напиши SQL-запрос, который выведет топ-3 заведения, которые являются самыми популярными
-- по количеству посещений и по количеству заказов, объединив результаты в один список.
-- Добавь столбец action_type, который будет содержать значения 'order' (заказ)
-- или 'visit' (посещение) в зависимости от того, из какой таблицы взяты данные.
-- Отсортируйте итоговый результат в порядке возрастания по столбцу action_type и в порядке
-- убывания по столбцу с количеством (count).

WITH visits AS (SELECT piz.name,
                       COUNT(*),
                       'visit' AS action_type
                FROM pizzeria piz
                    JOIN person_visits pv ON pv.pizzeria_id = piz.id
                GROUP BY piz.name
                ORDER BY 2 DESC
                LIMIT 3), 
     orders AS (SELECT piz.name,
                       COUNT(*),
                       'order' AS action_type
                FROM pizzeria piz
                    JOIN menu m ON m.pizzeria_id = piz.id
                    JOIN person_order po ON po.menu_id = m.id
                GROUP BY piz.name
                ORDER BY 2 DESC
                LIMIT 3)

SELECT *
FROM orders

UNION ALL

SELECT *
FROM visits

ORDER BY 3,
    2 DESC;