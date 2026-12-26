CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(pperson VARCHAR DEFAULT 'Dmitriy',
                                                   pprice NUMERIC DEFAULT 500,
                                                   pdate DATE DEFAULT '2022-01-08')
  RETURNS TABLE (pizzeria_name varchar) AS $name_pizzeria$
BEGIN
  RETURN QUERY

    WITH visits AS (SELECT pizzeria_id
             FROM person_visits pv
               JOIN person p ON p.id = pv.person_id
             WHERE p.name = pperson AND pv.visit_date = pdate)
    SELECT DISTINCT piz.name
    FROM pizzeria piz
      JOIN visits v ON v.pizzeria_id = piz.id
      JOIN menu m ON m.pizzeria_id = piz.id
    WHERE m.price < pprice;

END;
$name_pizzeria$ LANGUAGE plpgsql;


SELECT *
FROM fnc_person_visits_and_eats_on_date(pprice := 800);

SELECT *
FROM fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');