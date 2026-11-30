-- Semilla: coincidencia de proveedor anidado y ventana de la DIP 1413111.
-- Consulta de solo lectura; corte gold: 2026-11-27T21:06:24+00:00.
SELECT
  p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
  cns.parent_legal_name, cns.parent_quantity, cns.legal_name, cns.supplier_rut,
  cns.participation_type, cns.quantity, cns.n_orders_during,
  cns.amount_clp_during, cns.n_buyers, cns.n_same_institution,
  cns.also_declared_directly, cns.n_direct_declarants
FROM company_nested_supply cns
JOIN declaration d ON d.declaration_id = cns.declaration_id
JOIN person p ON p.person_id = d.person_id
WHERE p.full_name = 'LUIS ARTURO SQUELLA OVALLE'
  AND d.source_id = '1413111'
  AND cns.supplier_rut = '76924136'
  AND cns.is_primary_for_person;
