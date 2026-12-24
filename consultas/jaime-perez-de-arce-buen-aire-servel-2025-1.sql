-- Ejecutar con ec-gold-sql. La declaración es una foto, no prueba tenencia en 2025.
SELECT d.source_id,d.declaration_date,d.position,d.institution,c.legal_name,c.company_rut,c.quantity,c.is_controlling
FROM person p JOIN declaration d USING(person_id) JOIN company c USING(declaration_id)
WHERE p.full_name='JAIME RUBÉN PÉREZ DE ARCE ARAYA' AND c.company_rut='76213785';

SELECT ca.name,ca.office,ca.audit_status,ce.document_date,ce.document_number,ce.amount_clp,ce.amount_uf,ce.account_label,ce.is_rejected,ce.reimbursement_type
FROM campaign_expense ce JOIN campaign ca USING(campaign_id)
WHERE ce.supplier_rut='76213785' AND ca.name='JEANNETTE JARA ROMAN';

SELECT order_code,url,sent_date,status,route,buyer_name,amount_clp,amount_uf,supplier_name
FROM purchase_order WHERE order_code='2852-570-AG25';