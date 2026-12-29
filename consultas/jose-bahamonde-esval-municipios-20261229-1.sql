-- Oro: meta.build_date 2026-12-25T16:26:28+00:00; semilla de compras, no prueba de intervención.
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       supplier_name, amount_clp, amount_uf, url
FROM purchase_order
WHERE supplier_rut = '76000739'
  AND sent_date BETWEEN DATE '2026-03-27' AND DATE '2026-12-25'
  AND exclusion_reason IS NULL
ORDER BY amount_clp DESC;
