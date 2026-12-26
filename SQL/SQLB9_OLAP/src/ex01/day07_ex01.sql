-- Измени SQL-запрос из Задания 00 так, чтобы он возвращал имя человека (name),
-- а не его идентификатор.
-- Дополнительное условие - нужно вывести только топ-4 человека с наибольшим
-- количеством визитов во все пиццерии, отсортированных по имени человека.

SELECT p.name,
       COUNT(pizzeria_id) as count_of_visits
FROM person_visits pv
    JOIN person p ON p.id = pv.person_id
GROUP BY p.name
ORDER BY count_of_visits DESC,
         p.name
LIMIT 4;