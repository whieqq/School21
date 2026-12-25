-- Создай представление v_price_with_discount, которое возвращает заказы человека с указанием:

-- имени клиента (name),
-- названия пиццы (pizza_name),
-- реальной цены (price),
-- столбца discount_price (рассчитывается по формуле price - price * 0.1, то есть с 10% скидкой).
-- Отсортируй результаты по имени клиента (name), названию пиццы (pizza_name) и 
-- округли столбец discount_price до целго числа.

CREATE VIEW v_price_with_discount AS
SELECT p.name, 
       m.pizza_name, 
       m.price, 
       ROUND(m.price - m.price * 0.1) AS discount_price
FROM person p
JOIN person_order po ON po.person_id = p.id
JOIN menu m ON m.id = po.menu_id
ORDER BY 1, 2;