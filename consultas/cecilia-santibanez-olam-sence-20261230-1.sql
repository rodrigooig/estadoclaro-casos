-- Oro corte 2026-12-29T17:06:12+00:00. No sumar filas de declaraciones superpuestas.
SELECT DISTINCT p.full_name, d.source_id, d.declaration_date, d.position,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.timing,
       o.same_institution, o.tender_code, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'CECILIA MARGOT SANTIBAÑEZ CURIFUTA'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date DESC;
