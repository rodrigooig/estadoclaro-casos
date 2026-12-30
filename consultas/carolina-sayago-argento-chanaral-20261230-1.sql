-- Oro solo lectura, corte 2026-12-29T17:06:12+00:00.
-- Órdenes únicas del proveedor: no sumarlas por ítem ni por declaración.
SELECT order_code, url, sent_date, status, buyer_name, amount_clp, amount_uf,
       currency, is_agile, exclusion_reason
FROM purchase_order
WHERE supplier_rut = '77694314' AND exclusion_reason IS NULL
ORDER BY sent_date;

