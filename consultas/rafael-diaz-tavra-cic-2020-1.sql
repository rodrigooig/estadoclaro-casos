-- Oro solo lectura; meta.build_date 2026-12-08T21:18:57+00:00.
-- Cada OC se deduplica: una sociedad puede aparecer en varias filas de declaración.
SELECT DISTINCT d.source_id, o.order_code, o.sent_date, o.status, o.route,
       o.buyer_name, o.supplier_rut, o.amount_clp, o.amount_uf,
       o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'RAFAEL ANTONIO DÍAZ TAVRA'
  AND o.supplier_rut = '93830000'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.order_code IN ('1057509-5016-SE20', '3459-624-SE23')
ORDER BY o.sent_date;
