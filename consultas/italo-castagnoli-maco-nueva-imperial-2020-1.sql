-- Corte gold: 2026-12-25T16:26:28+00:00. Órdenes enlazadas a ventanas declaradas; no prueba pago ni intervención.
SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
       s.supplier_rut, s.legal_name, s.order_code, s.sent_date, s.status,
       s.route, s.buyer_name, s.amount_clp, s.amount_uf, s.same_institution, s.url
FROM declared_supply_order s
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'ITALO AMILCAR CASTAGNOLI LEONELLI'
  AND s.supplier_rut = '77759930'
  AND s.timing = 'during' AND s.exclusion_reason IS NULL
ORDER BY s.sent_date;
