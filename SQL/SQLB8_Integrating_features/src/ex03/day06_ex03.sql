-- Тебе необходимо обеспечить улучшение согласованности данных с одной стороны и повышение производительности — с другой.
-- 
-- Создай уникальный многоколоночный индекс (с именем idx_person_discounts_unique),
-- который предотвратит дублирование пар идентификаторов person_id и pizzeria_id.
-- 
-- После создания нового индекса, предоставь любое простое SQL-выражение, которое демонстрирует использование индекса
-- (с помощью EXPLAIN ANALYZE). Пример подтверждения приведён ниже:
-- 
-- ...
-- Index Scan using idx_person_discounts_unique on person_discounts
-- ...

DROP INDEX IF EXISTS idx_person_discounts_unique;
CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts USING btree (person_id, pizzeria_id);

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT *
                FROM person_discounts pd
                WHERE person_id = 1 AND pizzeria_id = 1;
COMMIT;