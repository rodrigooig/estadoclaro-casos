-- Semilla y verificación del cruce; ec-gold-sql, corte 2026-12-18T15:44:50+00:00.
SELECT p.full_name, o.supplier_rut, o.legal_name, d.source_id,
       d.declaration_date, d.institution, d.position, o.order_code,
       o.sent_date, o.status, o.route, o.buyer_name, o.amount_clp,
       o.amount_uf, o.url, o.same_institution
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = o.person_id
WHERE o.person_id = '8260330b045803b9eb8ddd39e43a2247'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
