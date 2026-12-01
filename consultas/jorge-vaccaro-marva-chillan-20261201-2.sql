-- Distinct procurement orders used in the ficha; same supplier RUT as declared in InfoProbidad.
SELECT order_code, sent_date, status, buyer_name, amount_clp, amount_uf
FROM purchase_order
WHERE supplier_rut = '78442800'
  AND buyer_name = 'I MUNICIPALIDAD DE CHILLAN'
  AND sent_date >= DATE '2021-01-01'
ORDER BY sent_date;

SELECT COUNT(DISTINCT order_code) AS n_orders,
       SUM(amount_clp) AS amount_clp,
       SUM(amount_uf) AS amount_uf
FROM purchase_order
WHERE supplier_rut = '78442800'
  AND buyer_name = 'I MUNICIPALIDAD DE CHILLAN'
  AND sent_date >= DATE '2026-01-01';
