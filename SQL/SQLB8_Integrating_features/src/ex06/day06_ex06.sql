-- Необходимо создать последовательность базы данных с именем seq_person_discounts (начиная со значения 1) и
-- установить значение по умолчанию для атрибута id таблицы person_discounts, чтобы оно автоматически бралось
-- из seq_person_discounts при каждой вставке.
-- 
-- Обрати внимание: следующее значение последовательности должно быть равно 1. В этом случае тебе нужно
-- установить актуальное значение для последовательности на основе формулы: "количество строк в таблице person_discounts" + 1.
-- В противном случае ты получишь ошибки нарушения ограничения первичного ключа (Primary Key violation constraint).

CREATE SEQUENCE seq_person_discounts START WITH 1;
SELECT setval('seq_person_discounts', (SELECT COUNT(*) + 1 FROM person_discounts));
ALTER TABLE person_discounts
  ALTER COLUMN id SET DEFAULT nextval('seq_person_discounts');