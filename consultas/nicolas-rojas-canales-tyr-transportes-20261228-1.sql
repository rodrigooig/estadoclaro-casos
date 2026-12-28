-- Oro meta.build_date 2026-12-25T16:26:28+00:00. Solo ec-gold-sql.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.url, o.same_institution
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'NICOLÁS ESTEBAN ROJAS CANALES'
  AND o.supplier_rut = '78179762' AND o.timing = 'during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
