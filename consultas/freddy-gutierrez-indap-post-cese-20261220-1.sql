-- Oro meta.build_date 2026-12-18T15:44:50+00:00. La etiqueta during es inferencia, no prueba de ejercicio.
SELECT p.full_name, d.source_id, d.declaration_date, d.declaration_type,
       d.start_date, d.end_date, d.institution, d.position,
       o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.status,
       o.route, o.amount_clp, o.amount_uf, o.timing, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'FREDDY OMAR GUTIERREZ TORRES'
  AND o.supplier_rut = '76500119'
  AND o.buyer_name ILIKE '%DESARROLLO AGROPECUARIO%'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.sent_date >= DATE '2022-09-01' AND o.sent_date < DATE '2022-11-01'
ORDER BY o.sent_date, o.order_code;
