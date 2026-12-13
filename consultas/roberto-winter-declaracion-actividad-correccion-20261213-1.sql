-- ec-gold-sql; corte meta.build_date 2026-12-12T02:23:16+00:00
-- Órdenes de ambos RUT; no atribuye titularidad a fechas posteriores.
SELECT supplier_rut, order_code, sent_date, amount_clp, amount_uf,
       status, route, buyer_name, supplier_name
FROM purchase_order
WHERE supplier_rut IN ('76256614', '76432361')
  AND exclusion_reason IS NULL
ORDER BY sent_date DESC;
