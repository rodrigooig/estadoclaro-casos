-- Oro meta.build_date 2026-12-16T04:17:27+00:00. Cada fila es una OC única.
SELECT order_code, sent_date, status, route, amount_clp, amount_uf, buyer_name, url
FROM purchase_order
WHERE supplier_rut = '76938510'
  AND buyer_name = 'SERVICIO DE SALUD ATACAMA HOSPITAL COPIA'
  AND sent_date BETWEEN DATE '2020-01-01' AND DATE '2020-12-31'
  AND exclusion_reason IS NULL
ORDER BY sent_date, order_code;
