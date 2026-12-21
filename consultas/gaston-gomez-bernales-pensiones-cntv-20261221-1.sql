-- Oro corte 2026-12-18T15:44:50+00:00; una fila por orden enlazada.
SELECT DISTINCT p.full_name,d.source_id,d.declaration_date,d.position,d.institution,
 o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.buyer_name,o.amount_clp,
 o.amount_uf,o.status,o.route,o.same_institution,o.url
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name='GASTÓN ALFONSO GÓMEZ BERNALES' AND o.supplier_rut='77751621'
 AND o.timing='during' AND o.exclusion_reason IS NULL AND o.buyer_name='SUPERINTENDENCIA DE PENSIONES'
ORDER BY o.sent_date;
