-- Прежде чем продолжить, напиши SQL-запрос, который возвращает названия пицц и соответствующие названия пиццерий.
-- Необходимо убедиться, что индексы работают для твоего SQL-запроса.

-- В качестве доказательства потребуется вывод команды EXPLAIN ANALYZE.

-- Ознакомься с примером вывода этой команды:
-- ...
-- ->  Index Scan using idx_menu_pizzeria_id on menu m  (...)
-- ...
-- Подсказка: Подумай, почему твои индексы могут не использоваться напрямую, и что нужно сделать, чтобы их задействовать?

BEGIN;
SET LOCAL enable_seqscan = off;
EXPLAIN ANALYZE SELECT m.pizza_name, piz.name
                FROM menu m
                JOIN pizzeria piz ON piz.id = m.pizzeria_id;
COMMIT;