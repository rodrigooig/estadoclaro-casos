-- Oro solo con ec-gold-sql; corte 2026-12-25T16:26:28+00:00.
-- Primera declaración: la fecha de adquisición es autodeclarada, no prueba continua.
SELECT p.full_name,d.source_id,d.declaration_date,d.start_date,d.position,d.institution,
       c.legal_name,c.company_rut,c.quantity,c.is_controlling,c.acquisition_date
FROM declaration d JOIN person p USING(person_id) JOIN company c USING(declaration_id)
WHERE p.full_name='LUIS RUZ OLIVARES' AND c.company_rut='77284899';
-- Una fila por orden vigente en el oro; verificar estado y monto en la ficha original.
SELECT order_code,sent_date,buyer_name,amount_clp,amount_uf,status,route,
       supplier_rut,supplier_dv,exclusion_reason,url
FROM purchase_order WHERE supplier_rut='77284899' ORDER BY sent_date;
