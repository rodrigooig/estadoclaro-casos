-- Oro: meta.build_date 2026-12-12T02:23:16+00:00. Una fila por OC primaria.
SELECT o.order_code, o.sent_date, o.status, o.buyer_name, o.amount_clp,
       o.amount_uf, o.route, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MARIA ISABEL GONZALEZ BARRIENTOS'
  AND o.supplier_rut = '78869030'
  AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date;
