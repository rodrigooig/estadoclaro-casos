-- Oro de 2026-12-12T02:23:16+00:00. Una fila por orden en la vista principal.
SELECT o.order_code,o.url,o.sent_date,o.status,o.route,o.amount_clp,o.amount_uf,
       o.timing,o.same_institution,o.buyer_name,o.supplier_rut
FROM declared_supply_order o JOIN declarant p USING(person_id)
WHERE p.person_id='d52e6c7c571d80f21c9c0e875a402159'
  AND o.supplier_rut='76772268' AND o.is_primary_for_person=true
ORDER BY o.sent_date;
