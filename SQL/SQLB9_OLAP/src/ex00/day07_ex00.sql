-- Выполним простую агрегацию. Напиши SQL-запрос, который возвращает идентификаторы людей (person_id)
-- и соответствующее количество посещений любых пиццерий.
-- Отсортируй результат по количеству посещений в порядке убывания (descending), а затем
-- по идентификатору человека (person_id) в порядке возрастания (ascending).

SELECT pv.person_id,
       COUNT(pizzeria_id) as count_of_visits
FROM person_visits pv
GROUP BY pv.person_id
ORDER BY count_of_visits DESC,
         pv.person_id;