-- Зарегистрируй новые заказы "greek pizza" для всех клиентов 25 февраля 2022 года.

INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT g,
       p.id,
       (SELECT id FROM menu WHERE pizza_name = 'greek pizza'),
       '2022-02-25'
FROM person p
JOIN generate_series((SELECT MAX(id) + 1 FROM person_order),
                     (SELECT MAX(id) FROM person_order) + (SELECT count(*) FROM person)) AS g
  ON g = (SELECT MAX(id) FROM person_order) + p.id;
