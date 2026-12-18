-- Oro: meta.build_date 2026-12-18T15:44:50+00:00
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       supplier_dv, amount_clp, amount_uf, currency, url
FROM purchase_order
WHERE supplier_rut = '78872080'
  AND sent_date >= DATE '2026-03-28'
  AND sent_date < DATE '2027-03-28'
  AND exclusion_reason IS NULL
ORDER BY sent_date;
