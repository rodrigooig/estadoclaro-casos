-- Corte gold meta.build_date 2026-12-18T15:44:50+00:00
-- Resumen del cruce; no implica que el nombre del activo sea el proveedor real.
SELECT s.legal_name,s.supplier_rut,s.supplier_dv,s.supplier_name,s.is_natural_person,s.n_orders_during,s.amount_clp_during,s.amount_uf_during,s.name_similarity,s.n_same_institution
FROM declared_supply s JOIN person p USING(person_id)
WHERE p.full_name='JUAN PABLO LEBEDINA ROMO';
