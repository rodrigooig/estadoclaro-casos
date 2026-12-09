-- Oro meta.build_date 2026-12-08T21:18:57+00:00. Órdenes únicas, ventana declarada, no pagos.
SELECT o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.tender_code, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
WHERE p.full_name = 'HERACLIO DEL CARMEN ROJAS VERGARA'
  AND o.supplier_rut = '76118039'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
