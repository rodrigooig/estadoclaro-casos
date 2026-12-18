-- Oro EstadoClaro, meta.build_date 2026-12-16T04:17:27+00:00.
-- Una fila por código en purchase_order; no suma ítems ni interpreta titularidad fuera de la DIP.
SELECT order_code, sent_date, status, route, tender_code, amount_clp, amount_uf,
       buyer_name, supplier_rut, supplier_dv, url
FROM purchase_order
WHERE supplier_rut = '76557650'
ORDER BY sent_date;
