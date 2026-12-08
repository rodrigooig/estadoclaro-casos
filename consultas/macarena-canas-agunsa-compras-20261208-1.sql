-- Corte gold: 2026-12-07T17:41:42+00:00. Órdenes narrables únicas por persona.
SELECT min(o.sent_date) AS inicio, max(o.sent_date) AS fin,
       count(*) AS filas, count(DISTINCT o.order_code) AS ordenes,
       count(DISTINCT o.buyer_name) AS compradores,
       sum(o.amount_clp) AS pesos_nominales, round(sum(o.amount_uf),2) AS uf,
       count(*) FILTER (WHERE o.same_institution) AS misma_institucion,
       count(*) FILTER (WHERE o.same_institution IS NULL) AS indeterminadas
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MACARENA FRANCISCA CAÑAS ARANDA'
  AND o.supplier_rut = '96566940' AND o.is_primary_for_person AND o.timing = 'during';

SELECT o.buyer_name, count(*) AS ordenes, sum(o.amount_clp) AS pesos_nominales,
       round(sum(o.amount_uf),2) AS uf
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MACARENA FRANCISCA CAÑAS ARANDA'
  AND o.supplier_rut = '96566940' AND o.is_primary_for_person AND o.timing = 'during'
GROUP BY o.buyer_name ORDER BY pesos_nominales DESC;

SELECT o.order_code,o.sent_date,o.status,o.buyer_name,o.amount_clp,o.amount_uf,o.route,o.same_institution,o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MACARENA FRANCISCA CAÑAS ARANDA'
  AND o.supplier_rut = '96566940' AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date DESC;
