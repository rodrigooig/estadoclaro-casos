-- Corte del oro: 2026-11-27T21:06:24+00:00. Solo ejecutar con ec-gold-sql.
-- Contrasta las órdenes únicas del RUT societario declarado, desde la asunción; revisar el detalle primario por cada código.
SELECT order_code, url, sent_date, status, route, tender_code, buyer_name,
       amount_clp, amount_uf, main_rubro
FROM purchase_order
WHERE supplier_rut = '76195295'
  AND sent_date >= DATE '2024-12-06'
  AND amount_clp > 0
  AND status NOT ILIKE '%cancel%'
ORDER BY sent_date, order_code;

-- Agregado reproducible, sin duplicar snapshots por persona/declaración.
SELECT count(DISTINCT order_code) AS n_orders,
       sum(amount_clp) AS total_clp,
       sum(amount_uf) AS total_uf,
       count(DISTINCT buyer_key) AS buyers
FROM purchase_order
WHERE supplier_rut = '76195295'
  AND sent_date >= DATE '2024-12-06'
  AND amount_clp > 0
  AND status NOT ILIKE '%cancel%';