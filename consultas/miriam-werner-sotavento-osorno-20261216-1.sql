-- Oro 2026-12-12T02:23:16+00:00. Ventanas acreditadas, una fila por orden en este resultado.
SELECT count(*) AS filas, count(DISTINCT order_code) AS codigos,
       round(sum(amount_clp)) AS monto_clp, round(sum(amount_uf),2) AS monto_uf,
       count(DISTINCT buyer_name) AS compradores,
       count(*) FILTER (WHERE same_institution) AS propio,
       count(*) FILTER (WHERE same_institution IS NULL) AS indeterminado
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='MIRIAM PILAR WERNER SÁNCHEZ' AND o.supplier_rut='76843469'
  AND o.timing='during' AND o.is_primary_for_person AND o.exclusion_reason IS NULL;
