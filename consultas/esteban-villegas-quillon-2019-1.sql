-- Oro corte 2026-12-22T16:39:21+00:00; revisar primarias para identidad y comprador.
SELECT order_code, sent_date, status, supplier_rut, supplier_dv, buyer_name,
       amount_clp, round(amount_uf, 2) AS uf, route, exclusion_reason, url
FROM purchase_order
WHERE supplier_rut = '76081485'
ORDER BY sent_date;
