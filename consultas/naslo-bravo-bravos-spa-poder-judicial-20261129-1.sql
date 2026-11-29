-- Semilla: participación declarada × proveedor público, y exposición por ventana.
SELECT d.full_name, x.declaration_date, x.position, x.institution, x.start_date,
       x.end_date, x.source_id, c.legal_name, c.company_rut, c.type,
       c.quantity, c.is_controlling, c.value_clp, c.acquisition_date,
       s.supplier_name, s.supplier_rut, s.n_orders_during, s.n_orders_after,
       s.n_orders_excluded, s.n_buyers, s.n_same_institution, s.n_direct_award,
       s.n_agile, s.amount_clp_during, s.amount_uf_during,
       s.first_order_date, s.last_order_date, s.name_similarity,
       s.is_widely_held, s.n_declarants
FROM declarant d
JOIN declared_supply s USING (person_id)
JOIN declaration x ON x.person_id = s.person_id AND x.is_current
JOIN company c ON c.declaration_id = x.declaration_id
              AND c.company_rut = s.supplier_rut
WHERE d.full_name = 'NASLO ALBERTO BRAVO PÉREZ'
  AND s.supplier_rut = '76958669';
