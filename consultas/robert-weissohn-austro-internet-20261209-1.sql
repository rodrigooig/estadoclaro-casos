-- Semillas: participaciones societarias anidadas con compras en ventana declarada.
-- Corte del oro: 2026-12-08T21:18:57+00:00. Ejecutar con ec-gold-sql.
SELECT p.full_name, n.legal_name, n.parent_legal_name, n.supplier_rut,
       n.window_start, n.n_orders_during, n.n_same_institution,
       n.amount_clp_during, n.parent_quantity, n.quantity
FROM company_nested_supply n JOIN person p USING (person_id)
WHERE n.is_primary_for_person AND n.n_orders_during > 0
ORDER BY n.n_same_institution DESC, n.amount_clp_during DESC LIMIT 30;
