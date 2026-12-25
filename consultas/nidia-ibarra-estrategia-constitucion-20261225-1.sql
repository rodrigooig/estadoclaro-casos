-- Corte gold: 2026-12-25T16:26:28+00:00. Ventanas acreditadas, órdenes no excluidas.
SELECT o.order_code, o.sent_date, o.status, o.amount_clp, o.amount_uf,
       o.buyer_name, o.route, o.is_direct_award, o.same_institution,
       o.url, d.source_id, d.declaration_date
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'NIDIA DEL CARMEN IBARRA FERNANDEZ'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
