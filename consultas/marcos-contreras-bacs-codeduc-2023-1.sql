-- Oro 2026-12-16T04:17:27+00:00. La ventana de declaración no acredita vigencia del cargo.
SELECT p.full_name, d.declaration_date, d.source_id, d.start_date, d.end_date,
       d.institution, d.position, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.timing,
       o.same_institution, o.url
FROM declared_supply_order o
JOIN person p ON p.person_id = o.person_id
JOIN declaration d ON d.declaration_id = o.declaration_id
WHERE p.full_name = 'MARCOS CONTRERAS ENOS'
  AND o.supplier_rut = '76155653'
  AND o.is_primary_for_person
ORDER BY o.sent_date;
