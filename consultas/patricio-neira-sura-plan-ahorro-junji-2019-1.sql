-- Oro corte 2026-12-04T19:31:03+00:00. Semillas: no interpretar article_4_stake como decisión legal.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during,
       s.n_buyers, s.amount_clp_during, s.n_same_institution
FROM declared_supply s JOIN person p USING (person_id)
WHERE s.article_4_stake AND s.n_orders_during >= 4
  AND s.amount_clp_during > 100000000 AND NOT s.is_widely_held
ORDER BY s.amount_clp_during DESC LIMIT 50;

-- Detalle del cruce, con órdenes individuales y contexto declarativo.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.url, o.tender_code,
       d.source_id, d.position, d.institution, d.declaration_date
FROM declared_supply_order o JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'PATRICIO LUCIANO NEIRA FERNANDEZ'
  AND o.timing = 'during'
ORDER BY o.sent_date, o.order_code;

SELECT c.legal_name, c.company_rut, c.type, c.quantity, c.is_controlling,
       c.value_clp, d.source_id, d.declaration_date
FROM company c JOIN declaration d USING (declaration_id)
JOIN person p USING (person_id)
WHERE p.full_name = 'PATRICIO LUCIANO NEIRA FERNANDEZ'
  AND c.company_rut = '96549050';

SELECT date, value, round(3726540 / value, 2) AS valor_plan_uf
FROM uf_series WHERE date = DATE '2019-07-29';
