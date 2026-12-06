-- Oro, meta.build_date 2026-12-04T19:31:03+00:00. Órdenes únicas en ventanas declaradas.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.same_institution, o.url, d.source_id
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'FRANCISCO JAVIER DEVIA ALDUNATE'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
