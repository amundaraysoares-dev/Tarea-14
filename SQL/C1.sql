SELECT p.name AS persona,
       e.name AS empresa,
       COALESCE(c.name->>'es_ES', c.name->>'en_US') AS pais
FROM res_partner AS p
         JOIN res_partner AS e ON p.parent_id = e.id
         LEFT JOIN res_country AS c ON e.country_id = c.id
WHERE p.is_company = false
ORDER BY e.name;