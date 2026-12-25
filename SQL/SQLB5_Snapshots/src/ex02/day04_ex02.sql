-- Создай представление базы данных с именем v_generated_dates, которое будет возвращать сгенерированные даты
-- с 1 января по 31 января 2022 года в типе DATE.
-- Необходимо упорядочить данные по столбцу generated_date.

CREATE VIEW v_generated_dates AS
SELECT g::date AS generated_date
FROM generate_series('2022-01-01'::date, '2022-01-31'::date, '1 day') AS g
ORDER BY 1;