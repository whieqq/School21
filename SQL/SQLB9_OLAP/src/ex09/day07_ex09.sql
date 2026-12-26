-- Напиши SQL-запрос, который возвращает агрегированную информацию
-- по адресу каждого человека.
-- В результат должны быть включены:
-- вычисляемый столбец с формулой: «Максимальный возраст -
-- (Минимальный возраст / Максимальный возраст)»,
-- средний возраст по каждому адресу average age per address),
-- результат сравнения формулы и среднего возраста (то есть, если значение
-- формулы больше среднего возраста, то значение должно быть True, иначе - False).
-- Результат необходимо отсортировать по столбцу с адресом.

-- address	formula	average	comparison

SELECT p.address,
       TRIM_SCALE(ROUND(MAX(p.age) - MIN(p.age::numeric) / MAX(p.age), 2)) AS formula,
       TRIM_SCALE(ROUND(AVG(p.age), 2)) AS average,
       TRIM_SCALE((MAX(p.age) - MIN(p.age) / MAX(p.age::numeric))) > AVG(p.age) AS comparison
FROM person p
GROUP BY p.address
ORDER BY 1;