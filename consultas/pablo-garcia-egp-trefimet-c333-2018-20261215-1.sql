-- Oro de EstadoClaro, meta.build_date 2026-12-12T02:23:16+00:00.
-- Autodeclaraciones societarias; no prueban participación en el proceso judicial.
SELECT d.declaration_date, d.source_id, d.position, d.institution,
       c.legal_name, c.company_rut, c.quantity, c.is_controlling
FROM declaration d
JOIN declarant p USING (person_id)
JOIN company c USING (declaration_id)
WHERE p.full_name = 'PABLO ENRIQUE GARCÍA GONZÁLEZ'
  AND c.company_rut = '76121832'
ORDER BY d.declaration_date DESC;
