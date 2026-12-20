-- Corte: meta.build_date = 2026-12-18T15:44:50+00:00. Ejecutar con ec-gold-sql.
-- Una orden puede aparecer varias veces por declaración: deduplicar por order_code.
SELECT d.source_id, d.declaration_date, d.institution, d.position,
       c.legal_name, c.company_rut, c.type, c.quantity, c.is_controlling
FROM declaration d JOIN person p USING (person_id) JOIN company c USING (declaration_id)
WHERE p.full_name = 'PEDRO ANDRÉS CÁCERES QUIROZ'
ORDER BY d.declaration_date;

SELECT order_code, sent_date, buyer_name, supplier_rut, supplier_dv, supplier_name,
       status, is_agile, amount_clp, amount_uf, url
FROM purchase_order WHERE supplier_rut = '77981802' ORDER BY sent_date;
