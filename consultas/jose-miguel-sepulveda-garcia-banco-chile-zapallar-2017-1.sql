-- JOSE MIGUEL SEPULVEDA GARCIA: órdenes a Zapallar ligadas a acciones de Banco de Chile.
-- Gold: meta.build_date = 2026-11-27T21:06:24+00:00. Leer solo con ec-gold-sql.
-- Una orden puede aparecer bajo más de una ventana de DIP; conservar una fila por código.
SELECT * EXCLUDE (rn)
FROM (
  SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
         c.legal_name, c.company_rut, c.type, c.quantity, c.is_controlling,
         s.n_declarants, s.article_4_stake,
         o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
         o.amount_clp, o.amount_uf, o.url,
         row_number() OVER (PARTITION BY o.order_code ORDER BY d.declaration_date) AS rn
  FROM person p
  JOIN declaration d USING (person_id)
  JOIN company c USING (declaration_id)
  LEFT JOIN company_supply s
    ON s.declaration_id = c.declaration_id AND s.asset_id = c.asset_id
  JOIN declared_supply_order o
    ON o.declaration_id = c.declaration_id AND o.asset_id = c.asset_id
  WHERE upper(p.full_name) = 'JOSE MIGUEL SEPULVEDA GARCIA'
    AND c.company_rut = '97004000'
    AND upper(o.buyer_name) LIKE '%ZAPALLAR%'
) q
WHERE rn = 1
ORDER BY sent_date;
