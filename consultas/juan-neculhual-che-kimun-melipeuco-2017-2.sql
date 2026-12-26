-- Oro meta.build_date 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
-- Historial de la empresa; no atribuir órdenes anteriores a la ventana declarada.
SELECT order_code, sent_date, status, route, buyer_name, amount_clp, amount_uf, url, exclusion_reason
FROM purchase_order WHERE supplier_rut = '76341209' ORDER BY sent_date;
