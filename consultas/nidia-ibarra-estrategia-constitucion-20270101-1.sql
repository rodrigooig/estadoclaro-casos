-- Oro: meta.build_date 2026-12-29T17:06:12+00:00. Semillas por comprador distinto; pueden duplicarse órdenes entre declaraciones.
SELECT p.full_name,o.legal_name,o.supplier_rut,d.institution,o.buyer_name,
 count(DISTINCT o.order_code) AS n,round(sum(o.amount_clp)) AS total,
 min(o.sent_date) AS fecha_inicial,max(o.sent_date) AS fecha_final
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE o.timing='during' AND o.exclusion_reason IS NULL AND o.n_declarants<=2
 AND o.same_institution IS DISTINCT FROM TRUE AND o.amount_clp>0
GROUP BY ALL HAVING count(DISTINCT o.order_code)>=3 ORDER BY total DESC LIMIT 200;

-- Pista elegida: excluye 2827-208-TD25 por nota de reemplazo, no porque su estado sea cancelado.
SELECT count(DISTINCT o.order_code) AS n,sum(o.amount_clp) AS clp,round(sum(o.amount_uf),2) AS uf
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='NIDIA DEL CARMEN IBARRA FERNANDEZ'
 AND o.buyer_name='I MUNICIPALIDAD DE CONSTITUCION'
 AND o.timing='during' AND o.exclusion_reason IS NULL
 AND o.order_code <> '2827-208-TD25';
