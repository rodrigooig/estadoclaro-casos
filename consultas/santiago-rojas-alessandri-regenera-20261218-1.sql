-- Corte gold meta.build_date: 2026-12-18T15:44:50+00:00.
-- Solo ec-gold-sql; OC únicas por proveedor, no prueba titularidad continuada.
SELECT order_code, sent_date, status, buyer_name, supplier_rut,
       amount_clp, amount_uf, route, url
FROM purchase_order
WHERE supplier_rut = '76940433'
  AND sent_date BETWEEN DATE '2022-04-28' AND DATE '2026-03-11'
ORDER BY sent_date;
