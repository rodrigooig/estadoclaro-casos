-- Oro de EstadoClaro, meta.build_date 2026-12-25T16:26:28+00:00.
-- Declaraciones que vinculan a Carlos Ramos García con el RUT examinado.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       c.company_rut, c.legal_name, c.quantity, c.is_controlling
FROM company c JOIN declaration d USING (declaration_id)
JOIN person p USING (person_id)
WHERE p.full_name = 'CARLOS RAMOS GARCÍA' AND c.company_rut = '76529353'
ORDER BY d.declaration_date DESC;
