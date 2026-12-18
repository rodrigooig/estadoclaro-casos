-- Declaraciones y sociedad; quantity es el campo ambiguo cantidad/porcentaje.
SELECT d.declaration_date, d.source_id, d.position, d.institution,
       c.legal_name, c.company_rut, c.quantity, c.is_controlling
FROM company c JOIN declaration d ON c.declaration_id=d.declaration_id
WHERE d.person_id='1d235fc18fa02bfcebe538b370d9a82d'
  AND c.company_rut='77560166'
ORDER BY d.declaration_date;
