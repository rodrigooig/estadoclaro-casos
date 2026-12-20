-- Oro: meta.build_date = 2026-12-18T15:44:50+00:00. Semilla: sociedades no marcadas article_4_stake.
SELECT p.full_name,s.legal_name,s.n_declarants,s.supplier_rut,s.n_orders_during,s.amount_clp_during,s.n_buyers
FROM declared_supply s JOIN person p USING(person_id)
WHERE NOT s.article_4_stake AND s.n_orders_during>=3 AND s.n_declarants<=3 AND s.amount_clp_during>10000000
ORDER BY s.amount_clp_during DESC;
-- La ventana por fechas es una pantalla de órdenes únicas; no acredita titularidad continuada.
SELECT order_code,sent_date,buyer_name,supplier_name,supplier_dv,amount_clp,amount_uf,status,route,url
FROM purchase_order WHERE supplier_rut='76213785'
AND sent_date BETWEEN DATE '2021-06-28' AND DATE '2024-12-06' AND exclusion_reason IS NULL
ORDER BY sent_date;
SELECT count(*) n,round(sum(amount_clp)) clp,round(sum(amount_uf),2) uf,min(sent_date) desde,max(sent_date) hasta
FROM purchase_order WHERE supplier_rut='76213785' AND sent_date BETWEEN DATE '2021-06-28' AND DATE '2024-12-06' AND exclusion_reason IS NULL;
SELECT order_code,sent_date,buyer_name,amount_clp,amount_uf,status,route FROM purchase_order
WHERE supplier_rut='76213785' AND buyer_name ILIKE '%ÑUÑOA%';
