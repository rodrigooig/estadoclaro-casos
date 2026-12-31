-- ec-gold-sql; corte meta.build_date 2026-12-29T17:06:12+00:00.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       d.start_date, d.end_date, d.declaration_type,
       c.legal_name, c.company_rut, c.quantity, c.is_controlling
FROM declaration d
JOIN person p USING (person_id)
JOIN company c USING (declaration_id)
WHERE p.full_name = 'NESTOR EDUARDO CRUCES BURGOS'
  AND c.company_rut = '76031052'
ORDER BY d.declaration_date DESC;
