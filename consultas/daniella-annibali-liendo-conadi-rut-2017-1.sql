-- Oro de corte 2026-12-16T04:17:27+00:00. Grano: código de OC.
SELECT p.full_name, x.sent_date, x.order_code, x.buyer_name, x.legal_name,
       x.supplier_rut, x.amount_clp, x.amount_uf, x.status, x.route, x.url,
       d.source_id, d.declaration_date, d.institution, d.position
FROM declared_supply_order x
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'DANIELLA FRANCCESCA ANNIBALI LIENDO'
  AND x.is_primary_for_person AND x.timing = 'during'
  AND x.exclusion_reason IS NULL
ORDER BY x.sent_date, x.order_code;
