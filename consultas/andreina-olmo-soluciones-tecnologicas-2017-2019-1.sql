-- Corte meta.build_date 2026-12-12T02:23:16+00:00; ec-gold-sql, solo lectura.
-- Ventana de cada declaración: no equivale a prueba independiente de ejercicio continuo.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.same_institution, o.url,
       d.source_id, d.position, d.institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'ANDREINA VITTORINA OLMO MARCHETTI'
  AND o.supplier_rut = '76290004'
  AND o.timing = 'during' AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
