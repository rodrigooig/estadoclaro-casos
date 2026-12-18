-- Oro: corte 2026-12-16T04:17:27+00:00; una fila por orden enlazada a declaración.
SELECT p.full_name,d.source_id,d.declaration_date,d.position,d.institution,
       o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.status,
       o.buyer_name,o.same_institution,o.route,o.amount_clp,o.amount_uf,o.url
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'JORGE ERNESTO HERMANN ANGUITA' AND o.timing='during'
ORDER BY o.sent_date;
