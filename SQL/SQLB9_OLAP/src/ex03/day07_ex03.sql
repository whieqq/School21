-- Напиши SQL-запрос, который покажет, как рестораны группируются по количеству
-- посещений и по количеству заказов, а затем объединит эти данные по названию пиццерии.
-- 
-- Можно использовать внутренний запрос из Задания 02 (Restaurants by Visits and by Orders)
-- без каких-либо ограничений на количество строк.
-- 
-- Добавь следующие правила:
-- 
-- Вычисли общую сумму заказов и посещений для каждой пиццерии (учитывай, что не все пиццерии
-- могут присутствовать в обеих таблицах).
-- Отсортируй результаты по столбцу total_count (общее количество) в порядке убывания,
-- а затем по столбцу name (название) в порядке возрастания.

WITH stats AS (SELECT piz.name,
                      COUNT(pizzeria_id),
                      'visit' AS action_type
               FROM pizzeria piz
                   JOIN person_visits pv ON pv.pizzeria_id = piz.id
               GROUP BY piz.name

               UNION ALL

               SELECT piz.name,
                      COUNT(pizzeria_id),
                      'order' AS action_type
               FROM pizzeria piz
                   JOIN menu m ON m.pizzeria_id = piz.id
                   JOIN person_order po ON po.menu_id = m.id
               GROUP BY piz.name)

SELECT s.name,
       SUM(s.count) AS total_count
FROM stats s
GROUP BY s.name
ORDER BY 2 DESC,
         1;