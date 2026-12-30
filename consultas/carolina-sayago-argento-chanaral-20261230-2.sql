-- Oro solo lectura, corte 2026-12-29T17:06:12+00:00.
SELECT d.source_id, d.declaration_date, d.start_date, d.position, d.institution,
       c.legal_name, c.company_rut, c.quantity, c.is_controlling
FROM company c JOIN declaration d ON c.declaration_id = d.declaration_id
JOIN person p ON p.person_id = d.person_id
WHERE p.full_name = 'CAROLINA PATRICIA SAYAGO BARROS'
  AND c.company_rut = '77694314'
ORDER BY d.declaration_date DESC;
