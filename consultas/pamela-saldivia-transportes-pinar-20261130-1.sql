-- Pregunta: ¿qué órdenes del Ministerio Público coinciden por RUT con la sociedad declarada por Pamela Saldivia?
-- Oro read-only; corte consultado: 2026-11-27T21:06:24+00:00.
SELECT
  p.full_name,
  d.source_id AS declaration_source_id,
  d.declaration_date,
  d.position,
  d.institution,
  c.legal_name,
  c.company_rut,
  c.type AS participation_type,
  c.quantity AS declared_quantity_or_percent,
  c.value_clp AS declared_value_clp,
  c.is_controlling,
  o.order_code,
  o.sent_date,
  o.status,
  o.route,
  o.buyer_name,
  o.amount_clp,
  o.amount_uf,
  o.timing,
  o.same_institution
FROM person p
JOIN declaration d USING (person_id)
JOIN company c USING (declaration_id)
JOIN declared_supply_order o
  ON o.person_id = p.person_id
 AND o.supplier_rut = c.company_rut
WHERE p.full_name = 'PAMELA DEL CARMEN SALDIVIA GUERRERO'
  AND c.company_rut = '76077428'
  AND o.buyer_key = 'MINISTERIO PUBLICO'
  AND o.timing = 'during'
  AND o.same_institution IS TRUE
ORDER BY o.sent_date, o.order_code;
