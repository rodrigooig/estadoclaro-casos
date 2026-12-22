-- Oro: corte 2026-12-22T16:39:21+00:00; una fila de sociedad anidada.
SELECT c.*, d.source_id, d.declaration_date, d.position, d.institution
FROM company_nested_supply c JOIN declaration d USING (declaration_id)
WHERE c.person_id = 'f12bef9a4e3b5f15775a341aa38b97f4'
  AND c.supplier_rut = '93281000' AND c.is_primary_for_person;
