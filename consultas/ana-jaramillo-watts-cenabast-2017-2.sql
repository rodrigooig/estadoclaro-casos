-- Corte 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
SELECT order_code, url, sent_date, status, route, buyer_name, amount_clp, amount_uf,
       currency, tender_code, exclusion_reason
FROM purchase_order
WHERE supplier_rut='84356800' AND sent_date >= '2017-03-28' AND sent_date < '2018-03-28'
  AND exclusion_reason IS NULL ORDER BY sent_date;
