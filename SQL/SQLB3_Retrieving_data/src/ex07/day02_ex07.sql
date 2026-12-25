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