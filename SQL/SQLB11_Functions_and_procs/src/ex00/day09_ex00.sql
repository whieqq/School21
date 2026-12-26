CREATE TABLE IF NOT EXISTS person_audit
( created TIMESTAMPTZ NOT NULL DEFAULT now(),
  type_event CHAR(1) NOT NULL DEFAULT 'I',
  row_id BIGINT NOT NULL,
  name VARCHAR,
  age INTEGER,
  gender VARCHAR,
  address VARCHAR,
  CONSTRAINT ch_type_event CHECK (type_event IN ('I', 'U', 'D'))
);

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit() RETURNS TRIGGER AS $person_audit$
BEGIN
  INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address)
  VALUES (DEFAULT, DEFAULT, NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);
  RETURN NULL;
END;
$person_audit$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trg_person_insert_audit AFTER INSERT ON person
  FOR EACH ROW EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address)
           VALUES (10,'Damir', 22, 'male', 'Irkutsk');