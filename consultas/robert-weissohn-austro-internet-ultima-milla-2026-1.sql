-- Oro: meta.build_date 2026-12-18T15:44:50+00:00
-- Sociedades anidadas y órdenes del proveedor, sin sumar titulares indirectos.
SELECT p.full_name, d.source_id, d.declaration_date, d.start_date,
       d.position, d.institution, s.parent_legal_name, s.parent_quantity,
       s.legal_name, s.supplier_rut, s.quantity, s.is_controlling,
       s.window_start, s.window_end, s.n_orders_during, s.amount_clp_during
FROM company_nested_supply s
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'ROBERT KURT WEISSOHN HECK'
ORDER BY d.declaration_date;
