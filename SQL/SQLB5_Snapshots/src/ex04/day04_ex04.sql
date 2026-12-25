-- Напиши SQL-запрос, реализующий формулу (R − S) ∪ (S − R), где:

-- R — таблица person_visits с фильтром по дате 2 января 2022 года,
-- S — та же таблица person_visits, но с фильтром по дате 6 января 2022 года.
-- Вычисления должны выполняться над множествами значений столбца person_id, 
-- и в результате должен быть только этот столбец. 
-- Отсортируй вывод по person_id и сохрани итоговый запрос в представлении v_symmetric_union.

-- (*) Честно говоря, определения «симметричного объединения» в теории множеств не существует. 
-- Это авторская интерпретация, основанная на правиле симметрической разности.

CREATE VIEW v_symmetric_union AS
WITH r AS (SELECT person_id FROM person_visits WHERE visit_date = '2022-01-02'),
     s AS (SELECT person_id FROM person_visits WHERE visit_date = '2022-01-06')
(SELECT person_id FROM r
 EXCEPT
 SELECT person_id FROM s)
UNION
(SELECT person_id FROM s
 EXCEPT
 SELECT person_id FROM r)
ORDER BY 1;