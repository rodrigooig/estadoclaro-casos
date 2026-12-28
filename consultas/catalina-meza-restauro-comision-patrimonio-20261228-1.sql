-- Oro corte 2026-12-25T16:26:28+00:00. Una fila por OC del cruce primario.
SELECT p.full_name, d.declaration_date, d.start_date, d.position, d.institution,
       d.source_id, o.order_code, o.sent_date, o.buyer_name, o.supplier_rut,
       o.legal_name, o.amount_clp, o.amount_uf, o.route, o.status,
       o.tender_code, o.timing, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'CATALINA DE LAS NIEVES MEZA ARRIAGADA'
  AND o.is_primary_for_person
ORDER BY o.sent_date;
