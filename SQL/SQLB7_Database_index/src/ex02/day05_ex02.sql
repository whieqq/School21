-- Создай функциональный B-Tree index с именем idx_person_name по столбцу name таблицы person.
-- Индекс должен содержать имена людей в верхнем регистре.

-- Напишите и предоставьте любой SQL-запрос с доказательством работы индекса (EXPLAIN ANALYZE),
-- демонстрирующим, что индекс idx_person_name используется.

DROP INDEX IF EXISTS idx_person_name;

CREATE INDEX idx_person_name ON person USING btree (UPPER(name));

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT p.name
                FROM person p
                WHERE UPPER(name) = ANY(ARRAY['DMITRIY','ANNA']);
COMMIT;