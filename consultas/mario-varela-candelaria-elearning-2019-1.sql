-- Oro corte meta.build_date 2026-12-03T02:20:48+00:00.
-- Una fila por orden y declaración acreditante; montos CLP y UF del oro.
SELECT p.full_name,d.source_id,d.declaration_date,d.institution,d.position,
 o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.buyer_name,
 o.status,o.route,o.tender_code,o.amount_clp,o.amount_uf,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='MARIO VARELA HERRERA'
 AND o.timing='during' AND o.is_primary_for_person
ORDER BY o.sent_date,o.order_code;
