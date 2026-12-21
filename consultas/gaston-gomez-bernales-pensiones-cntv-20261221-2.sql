-- Oro corte 2026-12-18T15:44:50+00:00. Pesos y UF derivadas: montos originales en UF difieren.
SELECT count(*) n,sum(amount_clp) pesos,round(sum(amount_uf),2) uf FROM (
 SELECT DISTINCT order_code,amount_clp,amount_uf FROM declared_supply_order o JOIN person p USING(person_id)
 WHERE p.full_name='GASTÓN ALFONSO GÓMEZ BERNALES' AND supplier_rut='77751621'
 AND timing='during' AND exclusion_reason IS NULL AND buyer_name='SUPERINTENDENCIA DE PENSIONES');
