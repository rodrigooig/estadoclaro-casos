-- Oro meta.build_date 2026-12-04T19:31:03+00:00. Una fila por OC primaria del cruce.
SELECT o.buyer_name, COUNT(*) AS n_ordenes, SUM(o.amount_clp) AS monto_clp,
       ROUND(SUM(o.amount_uf),2) AS monto_uf, MIN(o.sent_date) AS inicio, MAX(o.sent_date) AS fin,
       COUNT(*) FILTER (WHERE o.same_institution) AS propio,
       COUNT(*) FILTER (WHERE o.same_institution IS NULL) AS indeterminado
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='ANDREA CAROLINA SEPULVEDA DACHELET'
  AND o.supplier_rut='76681335' AND o.timing='during'
  AND o.exclusion_reason IS NULL AND o.is_primary_for_person
  AND o.sent_date >= DATE '2024-01-01'
GROUP BY 1 ORDER BY monto_clp DESC;
