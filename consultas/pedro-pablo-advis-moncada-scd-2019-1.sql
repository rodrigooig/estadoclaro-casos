-- Oro meta.build_date 2026-12-07T17:41:42+00:00.
-- Una orden por código: dos filas societarias declaradas duplican el cruce.
WITH oc AS (
  SELECT DISTINCT order_code, sent_date, buyer_name, amount_clp, amount_uf, same_institution
  FROM declared_supply_order
  WHERE person_id = 'd37407a6a3a7f93884a535c9a7b60953'
    AND supplier_rut = '71387800'
    AND timing = 'during' AND exclusion_reason IS NULL
)
SELECT count(*) AS n, sum(amount_clp) AS monto_clp, round(sum(amount_uf),2) AS monto_uf,
       min(sent_date) AS desde, max(sent_date) AS hasta,
       count(*) FILTER (WHERE same_institution) AS mismo,
       count(*) FILTER (WHERE same_institution IS NULL) AS indeterminado
FROM oc;
