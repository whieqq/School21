WITH d AS (SELECT d::date as missing_date
           FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') as d),
    pv AS (SELECT id, visit_date
           FROM person_visits pv
           WHERE pv.person_id = 1 OR pv.person_id = 2)

SELECT missing_date
FROM d
LEFT JOIN pv ON d.missing_date = pv.visit_date
WHERE pv.id IS NULL
ORDER BY 1;

