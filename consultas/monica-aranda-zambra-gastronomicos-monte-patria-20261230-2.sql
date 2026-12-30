-- Declaraciones en que el declarante consigna esa sociedad; ejecutar con ec-gold-sql.
SELECT d.source_id, d.declaration_date, d.position, d.institution, d.start_date,
       c.legal_name, c.company_rut, c.type, c.quantity, c.is_controlling, c.acquisition_date
FROM declaration d JOIN company c USING (declaration_id)
WHERE d.person_id = 'ea3bb473eb459f3e5cde103f370b24ea'
  AND c.company_rut = '76761773'
ORDER BY d.declaration_date;
