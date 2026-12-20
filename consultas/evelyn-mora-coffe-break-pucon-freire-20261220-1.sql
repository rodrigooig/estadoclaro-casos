-- Oro de solo lectura, meta.build_date 2026-12-18T15:44:50+00:00.
-- Cada fila es una orden atribuida a la declaración; no sumar por ítem.
SELECT o.order_code, o.sent_date, o.buyer_name, o.supplier_rut,
       o.amount_clp, o.amount_uf, o.status, o.route, o.tender_code,
       o.same_institution, d.source_id, d.declaration_date
FROM declared_supply_order o
JOIN person p ON p.person_id = o.person_id
JOIN declaration d ON d.declaration_id = o.declaration_id
WHERE p.full_name = 'EVELYN VIRGINIA MORA GALLEGOS'
  AND o.supplier_rut = '76494088'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
