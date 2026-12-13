-- Corte meta.build_date 2026-12-12T02:23:16+00:00. Ejecutar con ec-gold-sql.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       s.legal_name, s.supplier_rut, s.sent_date, s.order_code,
       s.amount_clp, s.amount_uf, s.status, s.route, s.buyer_name,
       s.same_institution, s.url
FROM declared_supply_order s JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'CAMILO NOÉ BRODSKY BERTONI'
  AND s.supplier_rut = '76047556'
  AND s.timing = 'during' AND s.is_primary_for_person
  AND s.exclusion_reason IS NULL
ORDER BY s.sent_date;
