-- Найди объединение пиццерий, в которые заказы делали исключительно женщины, и тех, в которые заказы делали исключительно мужчины. 
-- Другими словами, определи множества пиццерий, заказанных только женщинами и только мужчинами, и выполни операцию UNION над этими множествами. 
-- Обрати внимание, что слово «только» применяется строго к каждой гендерной группе. При использовании операторов множеств (UNION, EXCEPT, INTERSECT) не включай дубликаты.
-- Результат должен быть отсортирован по названию пиццерии.

( SELECT piz.name AS pizzeria_name
  FROM pizzeria piz
  JOIN menu m ON m.pizzeria_id = piz.id
  JOIN person_order po ON po.menu_id = m.id
  JOIN person p ON p.id = po.person_id
  WHERE p.gender = 'female'
EXCEPT
  SELECT piz.name AS pizzeria_name
  FROM pizzeria piz
  JOIN menu m ON m.pizzeria_id = piz.id
  JOIN person_order po ON po.menu_id = m.id
  JOIN person p ON p.id = po.person_id
  WHERE p.gender = 'male')

UNION

( SELECT piz.name AS pizzeria_name
  FROM pizzeria piz
  JOIN menu m ON m.pizzeria_id = piz.id
  JOIN person_order po ON po.menu_id = m.id
  JOIN person p ON p.id = po.person_id
  WHERE p.gender = 'male'
EXCEPT
  SELECT piz.name AS pizzeria_name
  FROM pizzeria piz
  JOIN menu m ON m.pizzeria_id = piz.id
  JOIN person_order po ON po.menu_id = m.id
  JOIN person p ON p.id = po.person_id
  WHERE p.gender = 'female')
ORDER BY 1;