-- Consulta exploratoria: cantidades para priorización, no evidencia por sí sola.
SELECT p.full_name, o.legal_name, o.supplier_rut, o.buyer_name,
       count(DISTINCT o.order_code) AS n, round(sum(o.amount_clp)) AS pesos,
       min(o.sent_date) AS desde, max(o.sent_date) AS hasta,
       string_agg(DISTINCT d.institution, '; ') AS institucion
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE o.timing='during' AND o.exclusion_reason IS NULL AND o.n_declarants <= 2
  AND o.is_primary_for_person AND o.amount_clp > 0
GROUP BY 1,2,3,4 HAVING count(DISTINCT o.order_code)>=3
ORDER BY pesos DESC LIMIT 35 OFFSET 35;
