-- ec-gold-sql; corte 2026-12-18T15:44:50+00:00. Una fila por orden.
SELECT DISTINCT p.full_name,d.declaration_date,d.source_id,d.position,d.institution,
 o.legal_name,o.supplier_rut,o.buyer_name,o.order_code,o.sent_date,
 o.amount_clp,o.amount_uf,o.status,o.route,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='RENATO RODRIGO ALBERTO BARTET ZAMBRANO'
 AND o.supplier_rut='89996200' AND o.timing='during'
 AND o.exclusion_reason IS NULL ORDER BY o.sent_date;
