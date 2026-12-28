-- Compara lo atribuido al mismo RUT en cada declaración, sin inferir titularidad.
SELECT d.source_id,d.declaration_date,d.position,d.institution,c.legal_name,c.company_rut,c.quantity,c.is_controlling
FROM declaration d JOIN person p USING(person_id) JOIN company c USING(declaration_id)
WHERE p.full_name='SERGIO RAFAEL FRANCISCO BORDOLI VERGARA' AND c.company_rut='77261280'
ORDER BY d.declaration_date DESC;
