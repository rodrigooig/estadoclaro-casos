-- Oro de corte 2026-12-12T02:23:16+00:00. Filas de orden únicas en la ventana declarada; no prueba vigencia societaria posterior a la declaración.
SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
       x.legal_name, x.supplier_rut, x.order_code, x.sent_date, x.status,
       x.route, x.buyer_name, x.amount_clp, x.amount_uf, x.same_institution, x.url
FROM declared_supply_order x
JOIN person p ON x.person_id = p.person_id
JOIN declaration d ON x.declaration_id = d.declaration_id
WHERE p.full_name = 'ALONSO NICOLAS FERNANDEZ ALLENDE'
  AND x.is_primary_for_person AND x.exclusion_reason IS NULL
ORDER BY x.sent_date;
