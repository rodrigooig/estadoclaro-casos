-- Oro: corte 2026-12-03T02:20:48+00:00. Una fila por orden primaria para persona.
SELECT p.full_name, o.order_code, o.sent_date, o.buyer_name, o.supplier_rut,
       o.amount_clp, o.amount_uf, o.route, o.status, o.tender_code,
       o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MARCELO JULIAN VILLENA CHAMORRO'
  AND o.supplier_rut = '76360890'
  AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date;
