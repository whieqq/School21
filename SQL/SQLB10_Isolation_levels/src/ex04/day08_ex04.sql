-- Session 1
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- перед обновлением рейтинга
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- после обновлением рейтинга и коммита
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';


-- Session 2
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
UPDATE pizzeria SET rating = 3.0 WHERE name= 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';