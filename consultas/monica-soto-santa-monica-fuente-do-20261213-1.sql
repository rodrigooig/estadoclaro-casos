-- Exploración de semillas; no interpreta el estado registral ni atribuye beneficios.
-- Corte meta.build_date: 2026-12-12T02:23:16+00:00.
SELECT p.full_name, o.legal_name, o.supplier_rut,
       count(DISTINCT o.order_code) AS n,
       round(sum(o.amount_clp)) AS monto,
       count(DISTINCT o.buyer_name) AS compradores,
       min(o.sent_date) AS desde, max(o.sent_date) AS hasta,
       any_value(d.institution) AS institucion
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE o.timing='during' AND o.exclusion_reason IS NULL
  AND o.article_4_stake AND o.n_declarants<=3
  AND o.same_institution IS NOT TRUE
GROUP BY 1,2,3
HAVING count(DISTINCT o.order_code)>=3
ORDER BY monto DESC LIMIT 40;
