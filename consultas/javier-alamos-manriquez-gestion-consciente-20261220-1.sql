-- Oro meta.build_date 2026-12-18T15:44:50+00:00; ejecutar con ec-gold-sql.
SELECT DISTINCT d.source_id,d.declaration_date,d.declaration_type,d.start_date,d.end_date,d.institution,d.position,o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.buyer_name,o.status,o.amount_clp,o.amount_uf,o.route,o.same_institution,o.url
FROM declared_supply_order o
JOIN declaration d ON d.declaration_id=o.declaration_id
WHERE o.person_id='0a65eeb86fe5b870dffd3caea503462f' AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date,o.order_code;
