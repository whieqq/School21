SELECT t1.action_date, p.name AS person_name
FROM (SELECT po.order_date AS action_date, po.person_id
            FROM person_order po
            INTERSECT
            SELECT pv.visit_date AS action_date, pv.person_id
            FROM person_visits pv ) t1
JOIN person p ON p.id = t1.person_id
ORDER BY 1, 2 DESC;