-- Corte meta.build_date 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
SELECT p.full_name, d.position, d.institution, d.declaration_date, d.source_id,
       c.legal_name, c.company_rut, c.type, c.quantity, c.is_controlling
FROM declaration d JOIN person p USING(person_id) JOIN company c USING(declaration_id)
WHERE p.full_name='ANA MARÍA JARAMILLO FUENZALIDA' AND c.company_rut='84356800';
