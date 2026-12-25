-- Найди все идентификаторы меню, которые никто не заказывал.
-- Результат должен быть отсортирован по идентификатору.

SELECT id AS menu_id
FROM menu
EXCEPT
SELECT menu_id
FROM person_order
ORDER BY 1;