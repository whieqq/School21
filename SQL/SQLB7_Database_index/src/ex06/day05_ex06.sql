-- Проанализируй приведенный ниже SQL-запрос с технической точки зрения
-- (не обращай внимания на логическую составляющую этого оператора).

-- SELECT
--     m.pizza_name AS pizza_name,
--     max(rating) OVER (PARTITION BY rating ORDER BY rating
--                       ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS k
-- FROM  menu m
-- INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
-- ORDER BY 1,2;
-- Создай новый B-Tree index с именем idx_1, который должен улучшить
-- показатель «Время выполнения» (Execution Time) этого запроса.
-- Предоставь доказательства улучшения с помощью команды EXPLAIN ANALYZE.

-- Подсказка: Это задание похоже на задачу "метода грубой силы" для поиска
-- хорошего покрывающего индекса (covering index),
-- поэтому перед каждым новым тестом удаляй индекс idx_1.


DROP INDEX IF EXISTS idx_1;

-- До:
BEGIN;
SET LOCAL enable_seqscan = off;
SET LOCAL enable_memoize = off;
EXPLAIN ANALYZE SELECT m.pizza_name AS pizza_name,
                       max(rating) OVER (PARTITION BY rating ORDER BY rating
                                         ROWS BETWEEN UNBOUNDED PRECEDING
                                                  AND UNBOUNDED FOLLOWING) AS k
FROM  menu m
 INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1,2;
COMMIT;

CREATE INDEX idx_1 ON pizzeria USING btree (rating) INCLUDE(id);

-- После:
BEGIN;
SET LOCAL enable_seqscan = off;
SET LOCAL enable_memoize = off;
EXPLAIN ANALYZE SELECT m.pizza_name AS pizza_name,
                       max(rating) OVER (PARTITION BY rating ORDER BY rating
                                         ROWS BETWEEN UNBOUNDED PRECEDING
                                                  AND UNBOUNDED FOLLOWING) AS k
FROM  menu m
 INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1,2;
COMMIT;