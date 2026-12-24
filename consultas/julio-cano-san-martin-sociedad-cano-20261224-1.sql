-- ec-gold-sql; corte meta.build_date 2026-12-22T16:39:21+00:00.
-- Una fila por orden durante una ventana acreditada, evita duplicar declaraciones.
SELECT DISTINCT order_code, sent_date, status, buyer_name, amount_clp, amount_uf, route
FROM declared_supply_order
WHERE person_id = '51d72acdea6dcbb2be0c2287d1139610'
  AND supplier_rut = '76394638' AND timing = 'during'
ORDER BY sent_date;
