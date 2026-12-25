-- Напиши два SQL-запроса (DML), которые удалят все новые заказы из задания 12 по дате заказа.
-- Затем удали пиццу «greek pizza» из меню.

DELETE FROM person_order
WHERE order_date = '2022-02-25';

DELETE FROM menu
WHERE pizza_name = 'greek pizza';