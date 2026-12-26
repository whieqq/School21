-- Тебе нужно добавить новую бизнес-возможность в модель данных.
-- Каждый клиент хочет видеть персональную скидку, а каждый бизнес стремится быть ближе к своим покупателям.
-- 
-- Представь систему персональных скидок для клиентов с одной стороны и пиццерий — с другой.
-- Тебе нужно создать новую таблицу отношений (задай ей имя person_discounts) со следующими правилами:
-- 
-- Определи атрибут id в качестве Primary Key
-- (посмотри на столбец id в существующих таблицах и выбери тот же тип данных).
-- 
-- Определи атрибуты person_id и pizzeria_id как Foreign Keys для соответствующих таблиц
-- (типы данных должны совпадать с типами столбцов id в соответствующих родительских таблицах).
-- 
-- Задай явные имена для ограничений внешнего ключа, используя шаблон fk_{table_name}_{column_name},
-- например, fk_person_discounts_person_id.
-- Добавь атрибут discount для хранения значения скидки в процентах. Учти, что значение скидки может быть числом
-- с плавающей запятой (используй тип данных numeric). Поэтому выбери соответствующий тип данных,
-- чтобы учесть эту возможность.

CREATE TABLE IF NOT EXISTS person_discounts (
    id BIGINT PRIMARY KEY,
    person_id BIGINT,
    pizzeria_id BIGINT,
    discount NUMERIC,
    CONSTRAINT fk_person_discounts_person_id FOREIGN KEY (person_id) REFERENCES person(id),
    CONSTRAINT fk_person_discounts_pizzeria_id FOREIGN KEY (pizzeria_id) REFERENCES pizzeria(id)
)