-- Oro: meta.build_date 2026-12-04T19:31:03+00:00. Semillas por comprador, no universo total.
SELECT p.full_name, o.person_id, o.legal_name, o.supplier_rut, o.buyer_name,
       count(DISTINCT o.order_code) AS n, round(sum(o.amount_clp)) AS monto
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE o.timing='during' AND o.is_primary_for_person AND o.article_4_stake
  AND o.exclusion_reason IS NULL AND o.same_institution IS NOT TRUE
GROUP BY ALL HAVING count(DISTINCT o.order_code)>=3
ORDER BY monto DESC LIMIT 100 OFFSET 45;
