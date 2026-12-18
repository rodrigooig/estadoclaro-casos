-- Oro, meta.build_date 2026-12-16T04:17:27+00:00. Una fila por código de orden.
SELECT order_code, sent_date, status, amount_clp, amount_uf, buyer_name, url
FROM purchase_order
WHERE supplier_rut = '77560166' AND buyer_name ILIKE '%PALENA%'
ORDER BY sent_date;
