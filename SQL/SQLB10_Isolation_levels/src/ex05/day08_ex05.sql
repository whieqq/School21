-- Session 1
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
SELECT SUM(rating) FROM pizzeria; -- до вставки и коммита в сессии 2
SELECT SUM(rating) FROM pizzeria; -- после вставки и коммита в сессии 2
COMMIT;
SELECT SUM(rating) from pizzeria;



-- Session 2
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
INSERT INTO pizzeria VALUES (10, 'Kazan Pizza', 5);
COMMIT;
SELECT SUM(rating) from pizzeria;
