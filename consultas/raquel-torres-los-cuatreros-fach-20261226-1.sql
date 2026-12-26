-- Oro: meta.build_date 2026-12-25T16:26:28+00:00. Una fila por OC.
SELECT order_code, sent_date, buyer_name, status, amount_clp, amount_uf
FROM purchase_order
WHERE supplier_rut = '77103837'
ORDER BY sent_date, order_code;
