-- Oro: corte 2026-12-29T17:06:12+00:00. Una fila por código en la ventana declarada.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name,
       o.amount_clp, o.amount_uf, o.route, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
WHERE p.full_name = 'JAIME ANDRES BERNALES LARRAIN'
  AND o.supplier_rut = '76894586'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
