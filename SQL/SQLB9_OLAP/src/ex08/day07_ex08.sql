-- Из данных известны личные адреса людей. Предположим, что человек
-- посещает только пиццерии в своем городе.
-- Напиши SQL-запрос, который возвращает:
-- Адрес (person address)
-- Название пиццерии (pizzeria name)
-- Общее количество заказов (count of orders) в этой пиццерии.
-- Отсортируй результат сначала по адресу, а затем по названию заведения.

SELECT p.address,
       piz.name,
       COUNT(p.address) AS count_of_orders
FROM person_order po
    JOIN menu m ON po.menu_id = m.id
    JOIN pizzeria piz ON m.pizzeria_id = piz.id
    JOIN person p ON p.id = po.person_id
GROUP BY p.address,
         piz.name
ORDER BY 1, 2;