-- Создай улучшенный многоколоночный B-Tree index с именем idx_person_order_multi
-- для приведенного ниже SQL-запроса.

-- SELECT person_id, menu_id,order_date
-- FROM person_order
-- WHERE person_id = 8 AND menu_id = 14;

-- Команда EXPLAIN ANALYZE должна вернуть план выполнения, соответствующий следующему шаблону.
-- Обрати особое внимание на использование сканирования "Index Only Scan"!

-- Index Only Scan using idx_person_order_multi on person_order ...

-- Предоставь любой SQL-запрос с доказательством работы индекса (EXPLAIN ANALYZE), демонстрирующим,
-- что индекс idx_person_order_multi используется.

DROP INDEX IF EXISTS idx_person_order_multi;

CREATE INDEX idx_person_order_multi ON person_order USING btree (person_id, menu_id, order_date);

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT person_id, menu_id,order_date
                FROM person_order
                WHERE person_id = 8 AND menu_id = 14;
COMMIT;