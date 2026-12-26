-- Напиши простой SQL-запрос, который возвращает список уникальных имен людей,
-- сделавших хотя бы один заказ в любой из пиццерий.
-- 
-- Отсортируй результат по имени человека.
-- Запрет: GROUP BY, any type (UNION,...) working with sets

SELECT DISTINCT p.name
FROM person_order po
    JOIN person p ON p.id = po.person_id
ORDER BY p.name;