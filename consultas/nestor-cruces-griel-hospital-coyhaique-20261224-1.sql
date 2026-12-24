-- Oro: meta.build_date 2026-12-22T16:39:21+00:00. 'during' no prueba vigencia de cargo.
SELECT DISTINCT d.source_id, d.declaration_date, d.position, d.institution,
 o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.buyer_name,
 o.amount_clp, o.amount_uf, o.status, o.route, o.url, o.timing
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'NESTOR EDUARDO CRUCES BURGOS'
  AND o.supplier_rut = '76031052' AND o.timing = 'during'
ORDER BY o.sent_date, o.order_code;
