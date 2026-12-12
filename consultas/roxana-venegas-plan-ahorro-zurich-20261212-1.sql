-- Oro: meta.build_date 2026-12-08T21:18:57+00:00. Órdenes únicas en ventanas declaradas; no equivale a pagos.
SELECT p.full_name, o.sent_date, o.order_code, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'ROXANA JACQUELINE VENEGAS DIAZ'
  AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date;

SELECT COUNT(DISTINCT o.order_code) AS n, SUM(o.amount_clp) AS clp,
       ROUND(SUM(o.amount_uf), 2) AS uf
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'ROXANA JACQUELINE VENEGAS DIAZ'
  AND o.is_primary_for_person AND o.timing = 'during';

SELECT ROUND(13248788/value,2) AS uf FROM uf_series WHERE date='2026-03-18';
