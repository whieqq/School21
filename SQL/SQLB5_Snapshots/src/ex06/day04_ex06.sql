-- Создай материализованное представление mv_dmitriy_visits_and_eats (с включенными данными) на основе SQL-запроса,
-- который находит название пиццерии, где Дмитрий был 8 января 2022 года и мог съесть пиццу дешевле 800 рублей
-- (этот запрос можно найти в проекте SQLB3_Retrieving data, Задание 07).

-- Для самопроверки можешь выполнить SQL-запрос к материализованному представлению mv_dmitriy_visits_and_eats
-- и сравнить результат с предыдущим запросом.

CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
WITH visits AS (SELECT pizzeria_id
             FROM person_visits pv
             JOIN person p ON p.id = pv.person_id
             WHERE p.name = 'Dmitriy' AND pv.visit_date = '2022-01-08')

SELECT DISTINCT piz.name
FROM pizzeria piz
JOIN visits v ON v.pizzeria_id = piz.id
JOIN menu m ON m.pizzeria_id = piz.id
WHERE m.price < 800
LIMIT 1;