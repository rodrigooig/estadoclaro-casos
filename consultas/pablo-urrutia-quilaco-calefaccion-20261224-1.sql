-- Oro meta.build_date 2026-12-22T16:39:21+00:00; órdenes únicas del cruce, no pagos.
SELECT o.order_code, o.sent_date, o.buyer_name, o.route, o.status,
       o.amount_clp, o.amount_uf, o.url, o.same_institution, d.source_id
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'PABLO ANTONIO URRUTIA MALDONADO'
  AND o.supplier_rut = '76119081'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
