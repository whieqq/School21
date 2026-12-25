-- Напиши SQL-запрос, который возвращает список:

-- названия пицц,
-- цены на пиццы,
-- названия пиццерий,
-- даты посещений
-- для клиента Kate с ценами в диапазоне от 800 до 1000 рублей.

-- Упорядочить результаты по названию пиццы, цене и названию пиццерии.

WITH person_kate AS (SELECT id
           FROM person
           WHERE name = 'Kate'),
     m AS (SELECT m.pizzeria_id, m.pizza_name, m.price
           FROM menu m 
           WHERE price BETWEEN 800 AND 1000)
     

SELECT m.pizza_name, m.price, piz.name AS pizzeria_name, pv.visit_date
FROM pizzeria piz
JOIN person_visits pv ON piz.id = pv.pizzeria_id
JOIN person_kate pk ON pk.id = pv.person_id
JOIN m ON m.pizzeria_id = piz.id
ORDER BY 1, 2, 3;
