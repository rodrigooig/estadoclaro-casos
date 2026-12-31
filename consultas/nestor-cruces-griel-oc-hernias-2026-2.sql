-- ec-gold-sql; corte 2026-12-29T17:06:12+00:00.
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       amount_clp, amount_uf, exclusion_reason, url
FROM purchase_order
WHERE supplier_rut = '76031052'
ORDER BY sent_date DESC;
