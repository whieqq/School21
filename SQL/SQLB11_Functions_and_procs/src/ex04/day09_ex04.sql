CREATE OR REPLACE FUNCTION fnc_persons_female() RETURNS SETOF person AS $person_female$
  SELECT id, name, age, gender, address
  FROM person
  WHERE gender = 'female';
$person_female$ LANGUAGE sql;

CREATE OR REPLACE FUNCTION fnc_persons_male() RETURNS SETOF person AS $person_male$
  SELECT id, name, age, gender, address
  FROM person
  WHERE gender = 'male';
$person_male$ LANGUAGE sql;


SELECT * FROM fnc_persons_male();
SELECT * FROM fnc_persons_female();