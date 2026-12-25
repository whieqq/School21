-- Измени цену на «greek pizza», уменьшив её на 10% от текущего значения.

UPDATE menu
SET price = price - price * 0.1
WHERE pizza_name = 'greek pizza';