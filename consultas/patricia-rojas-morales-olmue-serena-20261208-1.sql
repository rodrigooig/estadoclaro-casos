-- Oro: meta.build_date 2026-12-07T17:41:42+00:00. Una fila por OC en ventana acreditada.
SELECT o.order_code, o.sent_date, o.status, o.buyer_name, o.supplier_rut,
       o.legal_name, o.amount_clp, o.amount_uf, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'PATRICIA ISABEL ROJAS MORALES'
  AND o.supplier_rut = '77184980'
  AND o.timing = 'during' AND o.is_primary_for_person
ORDER BY o.sent_date;
