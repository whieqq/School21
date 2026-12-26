-- Session 1
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT SUM(rating) FROM pizzeria; -- до вставки и коммита в сессии 2
SELECT SUM(rating) FROM pizzeria; -- после вставки и коммита в сессии 2
COMMIT;
SELECT sum(rating) FROM pizzeria;



--Session #2
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
INSERT INTO pizzeria VALUES (11,'Kazan Pizza 2', 4);
COMMIT;
SELECT sum(rating) FROM pizzeria; 