-- Oro, corte 2026-12-08T21:18:57+00:00. Una fila por OC enlazada.
SELECT p.full_name, d.source_id, d.declaration_date, d.position,
       o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'PEDRO ENRIQUE GARCIA MUÑOZ'
  AND o.supplier_rut = '76078271' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;

-- Resumen 2026, montos nominales y UF de cada fecha de envío.
SELECT count(DISTINCT o.order_code) AS ordenes,
       sum(o.amount_clp) AS clp_nominal, round(sum(o.amount_uf), 2) AS uf,
       count(DISTINCT o.buyer_name) AS compradores
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'PEDRO ENRIQUE GARCIA MUÑOZ'
  AND o.supplier_rut = '76078271' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL AND o.sent_date >= DATE '2026-03-30';
