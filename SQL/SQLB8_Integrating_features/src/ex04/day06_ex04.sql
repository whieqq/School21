-- Добавь следующие правила ограничений (constraints) для существующих столбцов таблицы person_discounts:
-- 
-- Столбец person_id не должен содержать NULL (используй имя ограничения ch_nn_person_id).
-- Столбец pizzeria_id не должен содержать NULL (используй имя ограничения ch_nn_pizzeria_id).
-- Столбец discount не должен содержать NULL (используй имя ограничения ch_nn_discount).
-- Столбец discount должен иметь значение по умолчанию 0 (0%).
-- Столбец discount должен содержать значения в диапазоне от 0 до 100 (используй имя ограничения ch_range_discount).

ALTER TABLE person_discounts
  ADD CONSTRAINT ch_nn_person_id CHECK (person_id IS NOT NULL),
  ADD CONSTRAINT ch_nn_pizzeria_id CHECK (pizzeria_id IS NOT NULL),
  ADD CONSTRAINT ch_nn_discount CHECK (discount IS NOT NULL),
  ALTER COLUMN discount SET DEFAULT 0,
  ADD CONSTRAINT ch_range_discount CHECK (discount >= 0 AND discount <= 100);