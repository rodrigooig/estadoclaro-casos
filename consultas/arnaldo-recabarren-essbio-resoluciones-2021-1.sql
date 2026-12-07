-- Oro meta.build_date = 2026-12-04T19:31:03+00:00. Foto de declaraciones localizadas y sus sociedades.
SELECT d.source_id,d.declaration_date,d.start_date,d.end_date,d.institution,d.position,
       c.legal_name,c.company_rut,c.quantity,c.is_controlling
FROM declaration d JOIN person p USING (person_id)
LEFT JOIN company c USING (declaration_id)
WHERE p.full_name = 'ARNALDO RECABARREN PAU'
ORDER BY d.declaration_date,c.legal_name;

-- Valor UF en fecha de la declaración para convertir la cifra nominal declarada.
SELECT date,value,round(7119/value,4) AS valor_uf
FROM uf_series WHERE date=DATE '2026-09-20';
