-- Oro de EstadoClaro, corte 2026-12-29T17:06:12+00:00. Órdenes únicas del proveedor, no suma de declaraciones.
SELECT order_code, sent_date, status, buyer_name, supplier_rut, supplier_dv, amount_clp, amount_uf, route, url
FROM purchase_order
WHERE supplier_rut = '77762321' AND buyer_name ILIKE '%HIJUELAS%'
ORDER BY sent_date;

-- Las siete órdenes de 2024 son anteriores a la asunción declarada.
SELECT count(*) AS n, sum(amount_clp) AS pesos, round(sum(amount_uf), 2) AS uf
FROM purchase_order
WHERE supplier_rut = '77762321' AND buyer_name ILIKE '%HIJUELAS%'
  AND sent_date BETWEEN DATE '2024-01-01' AND DATE '2024-12-31';
