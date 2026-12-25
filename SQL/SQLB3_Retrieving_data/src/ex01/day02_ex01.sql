SELECT d::date as missing_date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') AS d
    LEFT JOIN person_visits pv ON pv.visit_date = d::date
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY 1;