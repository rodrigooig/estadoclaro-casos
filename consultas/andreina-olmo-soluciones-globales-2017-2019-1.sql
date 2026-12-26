-- Oro de corte 2026-12-25T16:26:28+00:00; una fila por orden seleccionada.
SELECT DISTINCT o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.url, o.route, o.status, o.same_institution, d.source_id, d.position
FROM declared_supply_order o JOIN person p ON p.person_id=o.person_id
JOIN declaration d ON d.declaration_id=o.declaration_id
WHERE p.full_name='ANDREINA VITTORINA OLMO MARCHETTI'
  AND o.supplier_rut='76290004' AND o.timing='during' AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
