-- Oro de corte 2026-12-25T16:26:28+00:00; contraste de orden única.
SELECT o.order_code, o.sent_date, o.amount_clp, o.amount_uf, o.status,
       o.route, o.buyer_name, o.url, d.source_id, d.declaration_date
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'LUIS FELIPE RAMOS MUGA'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.order_code = '3693-180-SE25';
