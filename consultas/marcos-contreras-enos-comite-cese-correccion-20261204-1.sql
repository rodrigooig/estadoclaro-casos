-- Oro: meta.build_date 2026-12-03T02:20:48+00:00. La ventana inferida NO acredita permanencia real.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
 o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
 po.currency, po.declared_amount, o.status, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN person p ON p.person_id=o.person_id
JOIN declaration d ON d.declaration_id=o.declaration_id
JOIN purchase_order po ON po.order_code=o.order_code
WHERE p.full_name='MARCOS CONTRERAS ENOS' AND o.timing='during'
ORDER BY o.sent_date;
