-- Oro: meta.build_date 2026-12-08T21:18:57+00:00. Una fila por orden vinculada.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.route, o.tender_code, o.buyer_name, o.amount_clp, o.amount_uf,
       o.same_institution, o.timing, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'PEDRO FERNANDO MILLAPÁN FAJARDO'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
