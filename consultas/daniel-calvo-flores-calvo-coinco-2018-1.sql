-- ec-gold-sql; corte meta.build_date 2026-12-16T04:17:27+00:00
-- Detalle único por orden y declaración asociada; el monto no prueba pago.
SELECT d.source_id,d.declaration_date,d.position,d.institution,o.legal_name,o.supplier_rut,
 o.order_code,o.sent_date,o.amount_clp,o.amount_uf,o.buyer_name,o.route,o.status,o.url
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'DANIEL JOSE CALVO FLORES' AND o.supplier_rut = '82353100'
 AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
