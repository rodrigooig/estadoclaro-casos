-- Oro de corte 2026-12-29T17:06:12+00:00. Una fila por código de orden.
WITH ordenes AS (
 SELECT DISTINCT s.order_code,s.sent_date,s.buyer_name,s.status,s.amount_clp,s.amount_uf,s.route,s.tender_code,s.same_institution
 FROM declared_supply_order s JOIN person p ON p.person_id=s.person_id
 WHERE p.full_name='PATRICIO LUCIANO NEIRA FERNANDEZ'
 AND s.supplier_rut='96549050' AND s.timing='during' AND s.exclusion_reason IS NULL
)
SELECT count(*) n, sum(amount_clp) clp,round(sum(amount_uf),2) uf,
 min(sent_date) desde,max(sent_date) hasta,
 count(*) FILTER (WHERE same_institution) misma_institucion
FROM ordenes;
