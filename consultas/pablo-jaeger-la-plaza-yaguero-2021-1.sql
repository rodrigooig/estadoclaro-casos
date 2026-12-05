-- Oro meta.build_date 2026-12-04T19:31:03+00:00; una fila por orden y sociedad.
WITH oc AS (
 SELECT DISTINCT o.supplier_rut,o.legal_name,o.order_code,o.buyer_key,o.sent_date,
 o.status,o.route,o.amount_clp,o.amount_uf,o.same_institution,o.url
 FROM declared_supply_order o JOIN person p USING(person_id)
 WHERE p.full_name='PABLO LUIS JAEGER COUSIÑO'
 AND o.timing='during' AND o.exclusion_reason IS NULL
 AND o.supplier_rut IN ('96909050','78895550')
)
SELECT supplier_rut,legal_name,count(*) AS ordenes,count(DISTINCT buyer_key) AS compradores,
 sum(amount_clp) AS pesos,round(sum(amount_uf),2) AS uf,
 count(*) FILTER (WHERE same_institution=true) AS propia,
 count(*) FILTER (WHERE same_institution IS NULL) AS indeterminada,
 min(sent_date) AS primera,max(sent_date) AS ultima
FROM oc GROUP BY 1,2;
