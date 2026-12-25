-- Найди пиццерии, которые посещали чаще женщины или чаще мужчины.
-- Сохраняй дубликаты при использовании операторов работы с множествами
-- (конструкции UNION ALL, EXCEPT ALL, INTERSECT ALL).
-- Отсортируй результат по названию пиццерии.

( SELECT piz.name as pizzeria_name
  FROM pizzeria piz
  JOIN person_visits pv ON piz.id = pv.pizzeria_id
  JOIN person p ON p.id = pv.person_id
  WHERE p.gender = 'female'
EXCEPT ALL
  SELECT piz.name as pizzeria_name
  FROM pizzeria piz
  JOIN person_visits pv ON piz.id = pv.pizzeria_id
  JOIN person p ON p.id = pv.person_id
  WHERE p.gender = 'male')

UNION ALL

( SELECT piz.name as pizzeria_name
  FROM pizzeria piz
  JOIN person_visits pv ON piz.id = pv.pizzeria_id
  JOIN person p ON p.id = pv.person_id
  WHERE p.gender = 'male'
EXCEPT ALL
  SELECT piz.name as pizzeria_name
  FROM pizzeria piz
  JOIN person_visits pv ON piz.id = pv.pizzeria_id
  JOIN person p ON p.id = pv.person_id
  WHERE p.gender = 'female')
ORDER BY 1;