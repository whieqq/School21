-- Используй 2 представления из Задания 00 и напиши SQL-запрос,
-- который выведет имена женщин и мужчин в одном списке.
-- Укажи сортировку списка по имени человека.

SELECT name
FROM v_persons_female

UNION ALL

SELECT name
FROM v_persons_male
ORDER BY 1;