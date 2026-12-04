-- Oro: meta.build_date 2026-12-04T19:31:03+00:00. Órdenes únicas del proveedor y comprador.
SELECT order_code, sent_date, status, route, supplier_rut, supplier_dv, buyer_name, amount_clp, amount_uf
FROM purchase_order
WHERE supplier_rut='76485627' AND buyer_name ILIKE '%BARNECHEA%'
ORDER BY sent_date;
SELECT count(*) AS n, sum(amount_clp) AS pesos_nominales, round(sum(amount_uf),2) AS uf_suma_por_fecha
FROM purchase_order
WHERE supplier_rut='76485627' AND buyer_name ILIKE '%BARNECHEA%';
