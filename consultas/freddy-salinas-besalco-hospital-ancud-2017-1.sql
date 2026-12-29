-- Oro de corte 2026-12-25T16:26:28+00:00; ejecutar con ec-gold-sql.
-- Valores originales en company: campo combinado de origen, no inferir porcentaje.
SELECT d.source_id,d.declaration_date,c.legal_name,c.company_rut,c.quantity,c.value_clp,c.type,c.is_controlling
FROM company c JOIN declaration d USING(declaration_id) JOIN person p USING(person_id)
WHERE p.full_name='FREDDY ALBERTO SALINAS SALINAS' AND c.company_rut='92434000' ORDER BY d.declaration_date DESC;
SELECT order_code,sent_date,status,buyer_name,amount_clp,amount_uf,route,url
FROM purchase_order WHERE supplier_rut='92434000' AND order_code='507428-1630-SE17';
SELECT date,value,round(916000/value,2) uf_2017,round(1650000/value,2) uf_2025
FROM uf_series WHERE date IN ('2017-03-29','2025-03-24');
SELECT count(*) n,sum(amount_clp) monto FROM purchase_order
WHERE supplier_rut='92434000' AND buyer_name LIKE '%MINISTERIO PUBLICO%'
AND sent_date>='2017-03-29' AND sent_date<'2026-03-28';
