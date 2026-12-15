-- Oro meta.build_date 2026-12-12T02:23:16+00:00; una fila por orden en la ventana declarada.
SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
       o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.buyer_name,
       o.amount_clp, o.amount_uf, o.status, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'NICOLE MICHELLE LEDOUX VARGAS'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
