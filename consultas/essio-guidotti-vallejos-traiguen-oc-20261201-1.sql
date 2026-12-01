-- Query: declared stake and procurement orders, gold read-only.
-- Reproduce in ec-gold-sql; artifact cutoff: 2026-11-27T21:06:24+00:00.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       c.legal_name, c.company_rut, c.type, c.quantity, c.value_clp,
       c.is_controlling, c.acquisition_date
FROM declaration d
JOIN company c USING (declaration_id)
WHERE d.source_id = '804395' AND c.company_rut = '77021353';

WITH person_hit AS (
  SELECT person_id FROM person WHERE full_name = 'ESSIO GUIDOTTI VALLEJOS' LIMIT 1
), orders AS (
  SELECT order_code, max(sent_date) AS sent_date, any_value(status) AS status,
         any_value(buyer_name) AS buyer_name, any_value(route) AS route,
         any_value(amount_clp) AS amount_clp, any_value(amount_uf) AS amount_uf
  FROM declared_supply_order
  WHERE person_id = (SELECT person_id FROM person_hit)
    AND supplier_rut = '77021353' AND timing = 'during'
  GROUP BY order_code
)
SELECT * FROM orders ORDER BY sent_date;

WITH person_hit AS (
  SELECT person_id FROM person WHERE full_name = 'ESSIO GUIDOTTI VALLEJOS' LIMIT 1
), orders AS (
  SELECT order_code, max(amount_clp) AS amount_clp, max(amount_uf) AS amount_uf,
         min(sent_date) AS sent_date
  FROM declared_supply_order
  WHERE person_id = (SELECT person_id FROM person_hit)
    AND supplier_rut = '77021353' AND timing = 'during'
  GROUP BY order_code
)
SELECT count(*) AS n_orders, sum(amount_clp) AS total_clp,
       sum(amount_uf) AS total_uf, min(sent_date) AS first_date,
       max(sent_date) AS last_date
FROM orders;
