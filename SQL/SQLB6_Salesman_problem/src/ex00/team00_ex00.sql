DROP TABLE IF EXISTS edges;

CREATE TABLE edges (
    point1 CHAR(1)    NOT NULL,
    point2 CHAR(1)    NOT NULL,
    cost   INTEGER    NOT NULL
);

INSERT INTO edges (point1, point2, cost) VALUES
    ('a', 'b', 10), ('b', 'a', 10),
    ('a', 'c', 15), ('c', 'a', 15),
    ('a', 'd', 20), ('d', 'a', 20),
    ('b', 'c', 35), ('c', 'b', 35),
    ('b', 'd', 25), ('d', 'b', 25),
    ('c', 'd', 30), ('d', 'c', 30);


WITH RECURSIVE

-- Количество различных городов в графе.
-- Считаем по обоим концам рёбер, чтобы не зависеть от того,
-- встречается ли город только в point1 или только в point2.
city_count AS (
    SELECT COUNT(DISTINCT city)::INTEGER AS n
    FROM (
        SELECT point1 AS city FROM edges
        UNION ALL
        SELECT point2 AS city FROM edges
    ) AS all_cities
),

-- Строим простые пути, начинающиеся из 'a'.
-- На этом этапе город 'a' считается уже посещённым,
-- поэтому возврат в 'a' до прохождения всех городов запрещён.
paths AS (
    -- База рекурсии: стартуем из города 'a', стоимость пока 0.
    SELECT
        'a'::TEXT        AS current_point,
        ARRAY['a']::TEXT[] AS tour,
        0::INTEGER       AS total_cost

    UNION ALL

    -- Рекурсивный шаг: добавляем следующий город, если он ещё не посещён.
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

-- Замыкаем путь в стартовую точку 'a'.
-- В этот момент в tour уже должны быть все города.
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

-- Выводим все туры с минимальной стоимостью.
SELECT
    total_cost,
    tour
FROM tours
WHERE total_cost = (SELECT MIN(total_cost) FROM tours)
ORDER BY
    total_cost ASC,
    tour ASC;