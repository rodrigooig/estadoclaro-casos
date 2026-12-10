-- Oro read-only, meta.build_date 2026-12-08T21:18:57+00:00.
-- Cada código es único para esta persona en la ventana; no extrapolar a pagos.
SELECT o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url, d.source_id
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'ALEXIS RODRIGO SALDÍAS MORAGA'
  AND o.supplier_rut = '76175782'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
