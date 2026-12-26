-- Session 1
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut'; -- сначала обновление в session 1
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';



-- Session 2
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut'; -- после обновления в session 1
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';