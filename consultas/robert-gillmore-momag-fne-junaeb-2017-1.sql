-- Corte meta.build_date 2026-12-12T02:23:16+00:00; ec-gold-sql, solo lectura.
-- Semilla: descartar previamente los apellidos ya indexados.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.n_orders_during,s.n_buyers,
       s.amount_clp_during,s.amount_uf_during
FROM declared_supply s JOIN declarant p USING(person_id)
WHERE s.n_declarants=1 AND s.n_orders_during>=2
  AND s.amount_clp_during BETWEEN 20000000 AND 100000000
  AND s.is_widely_held=false
ORDER BY s.amount_clp_during DESC;
