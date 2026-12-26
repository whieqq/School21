-- В соответствии с политикой управления данными (Data Governance Policies),
-- необходимо добавить комментарии к таблице и ее столбцам.
-- 
-- Примени это требование к таблице person_discounts. Добавь комментарии на английском или русском языке (на твое усмотрение),
-- объясняющие бизнес-назначение таблицы и всех ее атрибутов.

COMMENT ON TABLE person_discounts IS 'Хранит персональные скидки клиентов для конкретных пиццерий';
COMMENT ON COLUMN person_discounts.id IS 'Уникальный идентификатор записи о скидке';
COMMENT ON COLUMN person_discounts.person_id IS 'Ссылка на клиента (таблица person)';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Ссылка на пиццерию (таблица pizzeria)';
COMMENT ON COLUMN person_discounts.discount IS 'Размер скидки в процентах (от 0 до 100)';