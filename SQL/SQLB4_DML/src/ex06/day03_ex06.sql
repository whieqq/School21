-- Найди совпадающие названия пицц с одинаковой ценой, но из разных пиццерий.
-- Результат должен быть отсортирован по названию пиццы.
-- Ниже приведен пример данных.

-- pizza_name	pizzeria_name_1	pizzeria_name_2	price

WITH piz AS (SELECT m.pizza_name, piz.name as pizzeria_name, price
             FROM pizzeria piz
             JOIN menu m ON m.pizzeria_id = piz.id)

SELECT piz1.pizza_name, 
       piz1.pizzeria_name AS pizzeria_name_1, 
       piz2.pizzeria_name AS pizzeria_name_2, 
       piz1.price
FROM piz piz1
JOIN piz piz2 ON piz1.pizzeria_name < piz2.pizzeria_name 
             AND piz1.price = piz2.price 
             AND piz1.pizza_name = piz2.pizza_name
ORDER BY 1;