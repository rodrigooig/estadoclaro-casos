-- Corte oro: 2026-12-18T15:44:50+00:00; búsqueda de órdenes desde la declaración sin asumir tenencia continua.
SELECT order_code, sent_date, buyer_name, amount_clp, amount_uf, status, route, tender_code, url
FROM purchase_order
WHERE supplier_rut = '77202950' AND sent_date >= DATE '2024-07-22'
ORDER BY sent_date;
