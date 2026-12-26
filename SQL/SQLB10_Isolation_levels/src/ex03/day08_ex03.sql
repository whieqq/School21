-- Session 1
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- перед обновлением рейтинга
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- после обновлением рейтинга и коммита
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';


-- Session 2
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
UPDATE pizzeria SET rating = 3.6 WHERE name= 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';