-- Oro meta.build_date 2026-12-18T15:44:50+00:00. Una fila por OC, ventana declarada.
SELECT o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'LUIS GUILLERMO ALVAREZ DONOSO'
  AND o.supplier_rut = '76136616' AND o.timing = 'during'
  AND o.is_primary_for_person
ORDER BY o.sent_date;
