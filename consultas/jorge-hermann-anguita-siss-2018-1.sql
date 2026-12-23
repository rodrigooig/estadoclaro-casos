-- Oro, corte 2026-12-22T16:39:21+00:00. Una fila por declaración y orden enlazada.
SELECT p.full_name,d.source_id,d.declaration_date,d.start_date,d.position,d.institution,
       o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.buyer_name,o.amount_clp,
       o.amount_uf,o.status,o.url,o.route,o.timing,o.same_institution
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='JORGE ERNESTO HERMANN ANGUITA' AND o.is_primary_for_person
ORDER BY o.sent_date;
