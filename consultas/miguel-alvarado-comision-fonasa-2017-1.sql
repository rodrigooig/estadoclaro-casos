-- Corte gold: 2026-12-25T16:26:28+00:00. Una fila por orden del proveedor declarado.
-- Ventana parlamentaria: 22-07-2015 a 11-03-2018; el cero solo cubre purchase_order.
SELECT order_code, sent_date, buyer_name, status, amount_clp, amount_uf, route, exclusion_reason
FROM purchase_order
WHERE supplier_rut = '78803230'
  AND sent_date BETWEEN DATE '2015-07-22' AND DATE '2018-03-11'
ORDER BY sent_date, order_code;
