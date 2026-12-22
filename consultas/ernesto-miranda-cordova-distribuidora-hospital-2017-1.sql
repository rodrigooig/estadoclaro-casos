-- Oro corte 2026-12-18T15:44:50+00:00. Solo con ec-gold-sql.
-- Semillas: ampliar a sociedades con 2–5 declarantes y participación no controladora.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.n_declarants,s.n_orders_during,s.amount_clp_during,s.n_same_institution
FROM declared_supply s JOIN person p USING(person_id)
WHERE s.n_declarants BETWEEN 2 AND 5 AND s.n_orders_during>=2
  AND s.amount_clp_during BETWEEN 5000000 AND 500000000 AND NOT s.is_controlling
ORDER BY s.amount_clp_during DESC;
-- El detalle por persona no está en declared_supply_order; revisar órdenes únicas en purchase_order.
SELECT order_code,url,sent_date,status,route,buyer_name,amount_clp,amount_uf,tender_code
FROM purchase_order WHERE supplier_rut='78994890'
 AND sent_date BETWEEN '2017-03-29' AND '2019-01-22' AND exclusion_reason IS NULL
ORDER BY amount_clp DESC;
SELECT count(*) n,sum(amount_clp) clp,sum(amount_uf) uf
FROM purchase_order WHERE order_code IN ('4375-644-SE17','4375-531-SE17');
