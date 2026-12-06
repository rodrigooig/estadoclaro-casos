-- Oro de corte 2026-12-04T19:31:03+00:00; cada fila de declared_supply_order es (declaración, orden).
SELECT o.buyer_name, o.status, count(DISTINCT o.order_code) AS ordenes,
       round(sum(o.amount_clp)) AS pesos, round(sum(o.amount_uf), 2) AS uf
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'ALFONSO SEBASTIAN MILLAR QUEZADA'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
GROUP BY o.buyer_name, o.status ORDER BY o.buyer_name, o.status;
