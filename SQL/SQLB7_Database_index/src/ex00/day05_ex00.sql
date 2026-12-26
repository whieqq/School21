-- Создай простой BTree index для каждого внешнего ключа в нашей базе данных.
-- Шаблон имени должен соответствовать следующему правилу: idx_{имя_таблицы}_{имя_столбца}.

-- Например, имя индекса типа B-дерево для столбца pizzeria_id в таблице menu будет idx_menu_pizzeria_id.

DROP INDEX IF EXISTS idx_menu_pizzeria_id;
DROP INDEX IF EXISTS idx_person_visits_person_id;
DROP INDEX IF EXISTS idx_person_visits_pizzeria_id;
DROP INDEX IF EXISTS idx_person_order_person_id;
DROP INDEX IF EXISTS idx_person_order_menu_id;

CREATE INDEX idx_menu_pizzeria_id ON menu USING btree (pizzeria_id);
CREATE INDEX idx_person_visits_person_id ON person_visits USING btree (person_id);
CREATE INDEX idx_person_visits_pizzeria_id ON person_visits USING btree (pizzeria_id);
CREATE INDEX idx_person_order_person_id ON person_order USING btree (person_id);
CREATE INDEX idx_person_order_menu_id ON person_order USING btree (menu_id);