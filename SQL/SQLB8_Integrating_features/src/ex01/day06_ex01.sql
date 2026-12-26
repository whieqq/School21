-- Итак, у тебя есть структура для хранения скидок и можно двигаться дальше —
-- заполнить таблицу person_discounts новыми записями.
-- 
-- Перед тобой таблица person_order, в которой хранится история заказов клиентов.
-- Тебе нужно написать DML-оператор (INSERT INTO ... SELECT ...),
-- который заполнит таблицу person_discounts новыми записями, следуя приведенным правилам:
-- 
-- Сгруппируй данные по столбцам person_id и pizzeria_id.
-- Рассчитай размер персональной скидки по следующему псевдокоду:
-- Если количество заказов = 1, то скидка = 10.5
-- Иначе если количество заказов = 2, то скидка = 22
-- Иначе скидка = 30
-- Чтобы создать первичный ключ для таблицы person_discounts, используй следующую SQL-конструкцию 
-- (эта конструкция относится к разделу SQL о оконных функциях): ROW_NUMBER() OVER () AS id

INSERT INTO person_discounts
SELECT ROW_NUMBER() OVER () AS id,
       person_id,
       pizzeria_id,
       discount
FROM (
    SELECT po.person_id,
           m.pizzeria_id,
           CASE COUNT(po.id)
             WHEN 1 THEN 10.5
             WHEN 2 THEN 22
             ELSE 30
           END AS discount
    FROM person_order po
    JOIN menu m ON po.menu_id = m.id
    GROUP BY po.person_id, m.pizzeria_id
) t;