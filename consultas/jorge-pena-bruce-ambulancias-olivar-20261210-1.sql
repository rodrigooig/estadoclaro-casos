-- Oro de corte 2026-12-08T21:18:57+00:00; semilla y órdenes por código, no pagos.
SELECT p.full_name, d.declaration_date, d.source_id, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.amount_clp, o.amount_uf, o.buyer_name, o.route, o.tender_code,
       o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'JORGE ANTONIO PEÑA BRUCE'
  AND o.supplier_rut = '76234742' AND o.timing = 'during'
ORDER BY o.sent_date, o.order_code;
