-- Oro meta.build_date 2026-12-12T02:23:16+00:00. Órdenes únicas en ventana declarada.
SELECT o.order_code, o.sent_date, o.amount_clp, o.amount_uf, o.buyer_name,
       o.route, o.status, o.url, d.source_id, d.position, d.institution
FROM declared_supply_order o
JOIN person p ON p.person_id = o.person_id
JOIN declaration d ON d.declaration_id = o.declaration_id
WHERE p.full_name = 'PAULINA YAÑEZ GULA'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
