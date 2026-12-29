-- Oro: meta.build_date 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
-- La declaración, no el nombre, identifica a la persona; DISTINCT evita duplicar órdenes.
SELECT DISTINCT d.source_id,d.declaration_date,d.institution,d.position,
 o.order_code,o.sent_date,o.status,o.route,o.buyer_name,o.supplier_rut,
 o.legal_name,o.amount_clp,o.amount_uf,o.url,o.timing,o.same_institution
FROM declared_supply_order o JOIN declaration d USING(declaration_id)
WHERE d.source_id='946300' AND o.supplier_rut='76031052'
 AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date,o.order_code;
