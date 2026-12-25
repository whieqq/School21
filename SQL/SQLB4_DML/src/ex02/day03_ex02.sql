-- Используй SQL-запрос из Задания 01 и выведи названия пицц из пиццерии, которые никто не заказывал, включая соответствующие цены.
-- Результат должен быть отсортирован по названию пиццы и цене.


WITH id_not_order AS (SELECT id AS menu_id
                      FROM menu
                      EXCEPT
                      SELECT menu_id
                      FROM person_order)

SELECT m.pizza_name, m.price, piz.name AS pizzeria_name
FROM menu m
JOIN pizzeria piz ON piz.id = m.pizzeria_id
WHERE EXISTS (SELECT 1
              FROM id_not_order ino
              WHERE ino.menu_id = m.id)
ORDER BY 1, 2;
