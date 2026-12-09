-- Corte gold meta.build_date 2026-12-08T21:18:57+00:00; ejecutar con ec-gold-sql.
-- Una fila por OC y declaración; comprobar duplicidad antes de sumar.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       o.order_code, o.sent_date, o.status, o.buyer_name,
       o.amount_clp, o.amount_uf, o.route, o.url, o.same_institution
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = o.person_id
WHERE p.full_name = 'JACK OVIDIO BEHAR SARAVIA'
  AND o.supplier_rut = '76791082' AND o.timing = 'during'
ORDER BY o.sent_date;
