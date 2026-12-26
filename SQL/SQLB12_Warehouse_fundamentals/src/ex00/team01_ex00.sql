WITH lr AS (SELECT DISTINCT ON (c.id) c.id AS id,
                                      c.name AS currency_name,
                                      c.rate_to_usd AS last_rate_to_usd
            FROM currency c
            ORDER BY c.id, c.updated DESC)


SELECT COALESCE(u.name, 'not defined') AS name,
       COALESCE(u.lastname, 'not defined') AS lastname,
       b.type,
       SUM(b.money) as volume,
       COALESCE(lr.currency_name, 'not defined') AS currency_name,
       COALESCE(lr.last_rate_to_usd, 1) AS last_rate_to_usd,
       SUM(b.money) * COALESCE(lr.last_rate_to_usd, 1) AS total_volume_in_usd
FROM balance b
  FULL JOIN "user" u ON u.id = b.user_id
  LEFT JOIN lr ON lr.id = b.currency_id

GROUP BY 1, 2, 3,
         5, 6
ORDER BY 1 DESC, 2, 3;

       