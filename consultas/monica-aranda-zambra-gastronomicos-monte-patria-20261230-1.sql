-- Ejecutar con ec-gold-sql; corte meta.build_date 2026-12-29T17:06:12+00:00.
-- Órdenes únicas del RUT declarado, no extrapolar fuera de la cobertura de purchase_order.
SELECT order_code, sent_date, status, buyer_name, route, supplier_rut, supplier_dv,
       amount_clp, amount_uf, url
FROM purchase_order
WHERE supplier_rut = '76761773'
ORDER BY sent_date;
