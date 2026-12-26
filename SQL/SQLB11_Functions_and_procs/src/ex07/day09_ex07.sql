CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[]) RETURNS numeric AS $mmin$
BEGIN
  RETURN
    (SELECT MIN(x)
    FROM (SELECT unnest(arr) AS x) t);
END;
$mmin$ LANGUAGE plpgsql;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);