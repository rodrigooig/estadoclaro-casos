-- Oro corte 2026-12-12T02:23:16+00:00. Semilla de participaciones anidadas.
SELECT p.full_name,n.legal_name,n.parent_legal_name,n.supplier_rut,n.n_orders_during,n.n_same_institution,n.amount_clp_during,n.window_start,n.window_end,n.declaration_id
FROM company_nested_supply n JOIN declarant p USING(person_id)
WHERE n.is_primary_for_person AND n.n_orders_during>0
ORDER BY n.amount_clp_during DESC LIMIT 35;
