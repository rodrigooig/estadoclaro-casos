-- Resumen de órdenes del proveedor, deduplicadas por order_code.
-- amount_uf se conserva por fecha de cada orden; no se suman snapshots.
-- Oro: meta.build_date 2026-11-27T21:06:24+00:00
WITH orders AS (
  SELECT order_code, max(sent_date) AS sent_date,
         max(buyer_name) AS buyer_name, max(amount_clp) AS amount_clp,
         max(amount_uf) AS amount_uf, max(route) AS route
  FROM declared_supply_order
  WHERE person_id = (
    SELECT person_id FROM person
    WHERE full_name = 'PATRICIA ANDREA ORTIZ VON NORDENFLYCHT'
  )
    AND supplier_rut = '96505020'
  GROUP BY order_code
)
SELECT count(*) AS n_orders,
       sum(amount_clp) AS amount_clp,
       sum(amount_uf) AS amount_uf,
       count(*) FILTER (WHERE buyer_name ILIKE '%VIVIENDA%') AS n_serviu,
       sum(amount_clp) FILTER (WHERE buyer_name ILIKE '%VIVIENDA%') AS serviu_clp,
       sum(amount_uf) FILTER (WHERE buyer_name ILIKE '%VIVIENDA%') AS serviu_uf,
       count(*) FILTER (WHERE route ILIKE '%licitación pública%') AS n_public_tender
FROM orders;
