-- Обновим данные в материализованном представлении mv_dmitriy_visits_and_eats (Задание 06).

-- Добавь новый визит Дмитрия, соответствующий условиям представления,
-- но с другой пиццерией (отличной от результата Задания 06)
-- Обнови данные в mv_dmitriy_visits_and_eats


INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES ((SELECT MAX(id) + 1 FROM person_visits),
        (SELECT id FROM person WHERE name ='Dmitriy'),
        (SELECT m.pizzeria_id FROM menu m
          JOIN pizzeria piz ON piz.id = m.pizzeria_id
          WHERE m.price < 800 AND NOT EXISTS (SELECT 1 FROM mv_dmitriy_visits_and_eats mv WHERE mv.name = piz.name)
          LIMIT 1),
        '2022-01-08');

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;