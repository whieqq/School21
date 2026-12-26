-- Session 1
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
UPDATE pizzeria SET rating = 1 WHERE id = 1; -- до первого update session 2
UPDATE pizzeria SET rating = 1 WHERE id = 2; -- после первого update session 2
COMMIT;                                      -- после второго update session 2

-- Session 2
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
UPDATE pizzeria SET rating = 2 WHERE id = 2; -- после первого update session 1
UPDATE pizzeria SET rating = 2 WHERE id = 1; -- после второго update session 1
COMMIT;