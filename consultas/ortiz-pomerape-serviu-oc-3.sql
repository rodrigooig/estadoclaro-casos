-- Órdenes del proveedor bajo el RUT declarado, deduplicadas por order_code.
-- Oro: meta.build_date 2026-11-27T21:06:24+00:00
SELECT order_code, min(sent_date) AS sent_date,
       max(status) AS status, max(buyer_name) AS buyer_name,
       max(amount_clp) AS amount_clp, max(amount_uf) AS amount_uf,
       max(route) AS route, max(tender_code) AS tender_code
FROM declared_supply_order
WHERE person_id = (
  SELECT person_id FROM person
  WHERE full_name = 'PATRICIA ANDREA ORTIZ VON NORDENFLYCHT'
)
  AND supplier_rut = '96505020'
GROUP BY order_code
ORDER BY sent_date, order_code;
