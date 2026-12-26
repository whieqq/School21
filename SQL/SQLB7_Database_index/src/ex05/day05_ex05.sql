-- Создай частично уникальный B-Tree index с именем idx_person_order_order_date 
-- на таблице person_order 
-- для атрибутов person_id и menu_id 
-- с частичной уникальностью по столбцу order_date для даты '2022-01-01'.

-- Команда EXPLAIN ANALYZE должна возвращать следующий шаблон:

-- Index Only Scan using idx_person_order_order_date on person_order …


DROP INDEX IF EXISTS idx_person_order_order_date;

CREATE UNIQUE INDEX idx_person_order_order_date
ON person_order
USING btree (person_id, menu_id)
WHERE order_date = '2022-01-01';

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT person_id, menu_id
                FROM person_order
                WHERE order_date = '2022-01-01';
COMMIT;

BEGIN;
INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES (23, 1, 1, '2022-01-01');
ROLLBACK;