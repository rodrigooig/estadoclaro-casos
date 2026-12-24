-- ec-gold-sql; corte meta.build_date 2026-12-22T16:39:21+00:00.
-- Órdenes de la sociedad en el oro, incluidos períodos no acreditados.
SELECT order_code, sent_date, status, buyer_name, amount_clp, amount_uf, route
FROM purchase_order WHERE supplier_rut = '76394638' ORDER BY sent_date;
