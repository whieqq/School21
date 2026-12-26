WITH RECURSIVE

city_count AS (
    SELECT COUNT(DISTINCT city)::INTEGER AS n
    FROM (
        SELECT point1 AS city FROM edges
        UNION ALL
        SELECT point2 AS city FROM edges
    ) AS all_cities
),

paths AS (
    SELECT
        'a'::TEXT        AS current_point,
        ARRAY['a']::TEXT[] AS tour,
        0::INTEGER       AS total_cost

    UNION ALL

    SELECT
        e.point2::TEXT,
        p.tour || e.point2::TEXT,
        p.total_cost + e.cost
    FROM paths AS p
    JOIN edges AS e
        ON e.point1 = p.current_point
    WHERE NOT (e.point2::TEXT = ANY(p.tour))
      AND cardinality(p.tour) < (SELECT n FROM city_count)
),

tours AS (
    SELECT
        p.total_cost + e.cost AS total_cost,
        p.tour || 'a'::TEXT   AS tour
    FROM paths AS p
    JOIN edges AS e
        ON e.point1 = p.current_point
       AND e.point2 = 'a'
    WHERE cardinality(p.tour) = (SELECT n FROM city_count)
)

-- Выводим туры с минимальной и максимальной стоимостью.
SELECT
    total_cost,
    tour
FROM tours
WHERE total_cost IN (
    SELECT MIN(total_cost) FROM tours
    UNION
    SELECT MAX(total_cost) FROM tours
)
ORDER BY
    total_cost ASC,
    tour ASC;