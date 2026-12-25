-- Создай два представления в базе данных (с атрибутами, аналогичными исходной таблице), реализующие простую фильтрацию персон по полу. Присвойте представлениям соответствующие имена:

-- v_persons_female (для лиц женского пола)
-- v_persons_male (для лиц мужского пола)

CREATE VIEW v_persons_female AS
SELECT id, name, age, gender, address
FROM person p
WHERE gender = 'female';

CREATE VIEW v_persons_male AS
SELECT id, name, age, gender, address
FROM person p
WHERE gender = 'male';
