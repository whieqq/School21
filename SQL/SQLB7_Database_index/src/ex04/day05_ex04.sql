-- Cоздай уникальный B-Tree index с именем idx_menu_unique
-- для таблицы menu
-- для столбцов pizzeria_id и pizza_name.

-- Напиши и предоставь любой SQL-запрос с доказательством работы индекса (EXPLAIN ANALYZE), 
-- демонстрирующим, что индекс idx_menu_unique используется.

DROP INDEX IF EXISTS idx_menu_unique;

CREATE UNIQUE INDEX idx_menu_unique ON menu USING btree (pizzeria_id, pizza_name);

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT * 
                FROM menu 
                WHERE pizzeria_id = 1 
                  AND pizza_name = 'cheese pizza';
COMMIT;

BEGIN;
INSERT INTO menu (id, pizzeria_id, pizza_name, price) 
VALUES (21, 1, 'cheese pizza', 21);
ROLLBACK;