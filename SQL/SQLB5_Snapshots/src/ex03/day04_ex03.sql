-- Напиши SQL-запрос, который возвращает пропущенные дни посещений людей за январь 2022 года.
-- Для этой задачи используй представление v_generated_dates и отсортируй результат по столбцу missing_date.

SELECT vgd.generated_date AS missing_date
FROM v_generated_dates vgd
LEFT JOIN person_visits pv ON vgd.generated_date = pv.visit_date
WHERE pv.id IS NULL
ORDER BY 1;
