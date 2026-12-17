-- Oro: corte 2026-12-16T04:17:27+00:00. La ventana no demuestra propiedad continua.
SELECT o.order_code, o.sent_date, o.amount_clp, o.amount_uf, o.status,
       o.route, o.url, o.buyer_name, o.same_institution, d.source_id,
       d.institution, d.position
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d ON o.declaration_id = d.declaration_id
WHERE p.full_name = 'PATRICIA ISABEL ROJAS MORALES'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.is_primary_for_person
ORDER BY o.sent_date;
