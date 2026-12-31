-- Ejecutar con ec-gold-sql; corte 2026-12-29T17:06:12+00:00.
SELECT p.full_name,d.source_id,d.declaration_date,d.position,d.institution,
 o.order_code,o.sent_date,o.status,o.route,o.buyer_name,o.amount_clp,o.amount_uf,
 o.url,o.same_institution,o.legal_name,o.supplier_rut
FROM declared_supply_order o
JOIN declaration d ON d.declaration_id=o.declaration_id
JOIN person p ON p.person_id=o.person_id
WHERE p.full_name='CLAUDIO GONZALO ARENAS FLORES'
 AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date DESC;
