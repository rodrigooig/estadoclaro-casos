-- Serie de declaraciones y sociedad, identidad por person_id + RUT social.
-- Oro: meta.build_date 2026-11-27T21:06:24+00:00
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       d.start_date, d.declaration_type, c.legal_name, c.company_rut,
       c.type, c.quantity, c.is_controlling, c.value_clp
FROM person p
JOIN declaration d USING (person_id)
JOIN company c USING (declaration_id)
WHERE p.full_name = 'PATRICIA ANDREA ORTIZ VON NORDENFLYCHT'
  AND c.company_rut = '96505020'
ORDER BY d.declaration_date;
