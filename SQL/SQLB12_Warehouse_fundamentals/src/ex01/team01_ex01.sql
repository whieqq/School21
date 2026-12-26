INSERT INTO currency VALUES (100, 'EUR', 0.85, '2022-01-01 13:29');
INSERT INTO currency VALUES (100, 'EUR', 0.79, '2022-01-08 13:29');

WITH act_curr AS (SELECT DISTINCT b.currency_id, b.updated
                 FROM balance b),
     ranked AS (SELECT ac.currency_id, ac.updated,
                       c.name AS currency_name,
                       c.rate_to_usd,
                       ROW_NUMBER() OVER (PARTITION BY ac.currency_id, ac.updated
                                          ORDER BY CASE WHEN c.updated < ac.updated THEN 0 ELSE 1 END,
                                                   CASE WHEN c.updated < ac.updated THEN ac.updated - c.updated
                                                        ELSE c.updated - ac.updated END) AS rn
                FROM act_curr ac
                  JOIN currency c ON c.id = ac.currency_id),
     rate AS (SELECT currency_id, updated, currency_name, rate_to_usd
              FROM ranked
              WHERE rn = 1)

SELECT COALESCE(u.name, 'not defined') AS name,
       COALESCE(u.lastname, 'not defined') AS lastname,
       r.currency_name,
       b.money * r.rate_to_usd AS currency_in_usd
FROM balance b
  JOIN rate r ON r.currency_id = b.currency_id AND r.updated = b.updated
  LEFT JOIN "user" u ON u.id = b.user_id
ORDER BY 1 DESC, 2, 3;