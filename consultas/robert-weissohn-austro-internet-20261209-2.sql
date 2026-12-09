-- Órdenes no excluidas del proveedor desde la asunción declarada.
-- Corte 2026-12-08T21:18:57+00:00; ejecutar con ec-gold-sql.
SELECT order_code, sent_date, status, amount_clp, amount_uf, currency,
       buyer_name, route, url
FROM purchase_order
WHERE supplier_rut = '78872080' AND sent_date >= DATE '2025-02-03'
  AND exclusion_reason IS NULL
ORDER BY sent_date;
