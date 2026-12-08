-- Oro read-only; corte 2026-12-07T17:41:42+00:00.
-- Pista: patrón de contratos por proveedor y comprador; filtros sobre ventana declarada.
SELECT p.full_name, s.supplier_name, s.supplier_rut, o.buyer_name,
       count(DISTINCT o.order_code) AS n, round(sum(o.amount_clp)) AS pesos,
       min(o.sent_date) AS primera, max(o.sent_date) AS ultima
FROM declared_supply_order o
JOIN declarant p USING(person_id)
JOIN declared_supply s USING(person_id,supplier_rut)
WHERE o.timing='during' AND o.is_primary_for_person AND o.is_direct_award
  AND o.sent_date >= '2022-01-01' AND o.exclusion_reason IS NULL
  AND coalesce(s.is_widely_held,false)=false
GROUP BY 1,2,3,4 HAVING count(DISTINCT o.order_code)>=3
ORDER BY pesos DESC LIMIT 45;

-- Grano: orden única asignada a la declaración primaria de la persona.
SELECT o.order_code,o.sent_date,o.status,o.buyer_name,o.amount_clp,o.amount_uf,
       o.route,o.url,d.source_id,d.declaration_date
FROM declared_supply_order o
JOIN declarant p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='IVONNE FRANCISCA CORTES MORA'
  AND o.supplier_rut='76669660' AND o.timing='during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.amount_clp DESC;

SELECT d.source_id,d.declaration_date,d.institution,d.position,s.supplier_rut,
       s.supplier_dv,s.legal_name,s.n_orders_during,s.n_buyers,
       s.n_same_institution,s.amount_clp_during,s.amount_uf_during
FROM declaration d JOIN declarant p USING(person_id)
JOIN declared_supply s USING(person_id)
WHERE p.full_name='IVONNE FRANCISCA CORTES MORA' AND d.is_current
  AND s.supplier_rut='76669660';
