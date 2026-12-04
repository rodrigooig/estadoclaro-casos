-- Oro meta.build_date 2026-12-03T02:20:48+00:00. Las ventanas son modelos, no prueba de vigencia.
SELECT o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.status, o.route, o.timing, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
WHERE p.full_name = 'GABRIEL IGNACIO OSORIO VARGAS'
  AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date;

SELECT count(*) AS ordenes, sum(o.amount_clp) AS monto_clp,
       round(sum(o.amount_uf), 2) AS monto_uf, count(DISTINCT o.buyer_name) AS compradores
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'GABRIEL IGNACIO OSORIO VARGAS'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.sent_date < DATE '2023-11-08';
