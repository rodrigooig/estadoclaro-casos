-- Oro: meta.build_date 2026-12-16T04:17:27+00:00. Cada fila es una orden atribuida por ventana.
SELECT p.full_name, o.order_code, o.url, o.sent_date, o.status, o.route,
       o.buyer_name, o.amount_clp, o.amount_uf, o.same_institution,
       d.source_id, d.declaration_date, d.position, d.start_date,
       o.legal_name, o.supplier_rut
FROM declared_supply_order o
JOIN declaration d ON o.declaration_id = d.declaration_id
JOIN person p ON p.person_id = o.person_id
WHERE p.full_name = 'FRANCISCO JAVIER BALBONTÍN GONZÁLEZ'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
