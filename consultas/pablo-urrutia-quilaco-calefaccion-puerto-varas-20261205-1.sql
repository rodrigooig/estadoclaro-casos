-- Oro corte 2026-12-04T19:31:03+00:00. Una fila por orden, sin exclusiones.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.supplier_rut, o.same_institution, o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'PABLO ANTONIO URRUTIA MALDONADO'
  AND o.supplier_rut = '76119081' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
