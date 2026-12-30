-- Oro meta.build_date 2026-12-29T17:06:12+00:00; ec-gold-sql, solo lectura.
SELECT order_code,url,sent_date,status,buyer_name,supplier_name,supplier_rut,supplier_dv,amount_clp,amount_uf,currency,declared_amount,route,tender_code,exclusion_reason
FROM purchase_order WHERE supplier_rut='76187287' ORDER BY sent_date;
SELECT d.source_id,d.declaration_date,d.institution,d.position,c.legal_name,c.company_rut,c.quantity,c.is_controlling,c.value_clp,c.type
FROM company c JOIN declaration d USING(declaration_id) JOIN person p USING(person_id)
WHERE p.full_name='SEBASTIÁN ANDRÉS LÓPEZ MAGNASCO' AND c.company_rut='76187287' ORDER BY d.declaration_date;
