-- Oro: meta.build_date 2026-12-12T02:23:16+00:00; una fila por OC enlazada.
SELECT d.source_id, d.declaration_date, d.start_date, d.position, d.institution,
       o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'CATALINA DE LAS NIEVES MEZA ARRIAGADA'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
