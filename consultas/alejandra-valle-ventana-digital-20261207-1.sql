-- Oro de EstadoClaro: meta.build_date 2026-12-04T19:31:03+00:00.
-- Universo de órdenes del proveedor, sin limitar a ventanas de declaración.
SELECT order_code, sent_date, status, buyer_name, supplier_rut, supplier_dv,
       amount_clp, amount_uf, currency, route, exclusion_reason
FROM purchase_order
WHERE supplier_rut = '77183298'
ORDER BY sent_date, order_code;
