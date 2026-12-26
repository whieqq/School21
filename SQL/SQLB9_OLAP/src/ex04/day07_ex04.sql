-- Напиши SQL-запрос, который возвращает имя человека (person name) и соответствующее количество
-- посещений любых пиццерий при условии, что это количество превышает 3 раза (> 3).
-- Запрет: WHERE

SELECT p.name,
       COUNT(pv.id) AS count_of_visits
FROM person_visits pv
    JOIN person p ON p.id = pv.person_id
GROUP BY p.name
HAVING COUNT(pv.id) > 3;