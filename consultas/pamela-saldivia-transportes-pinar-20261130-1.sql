-- Pregunta: ¿qué órdenes del Ministerio Público coinciden por RUT con la sociedad declarada por Pamela Saldivia?
-- La declaración de referencia fija identidad/participación; las órdenes se deduplican por código porque la ventana declarada aparece en más de una DIP.
-- Oro read-only; corte consultado: 2026-11-27T21:06:24+00:00.
WITH subject AS (
  SELECT DISTINCT p.person_id, p.full_name, d.source_id AS declaration_source_id,
         d.declaration_date, d.position, d.institution,
         c.legal_name, c.company_rut, c.type AS participation_type,
         c.quantity AS declared_quantity_or_percent,
         c.value_clp AS declared_value_clp, c.is_controlling
  FROM person p
  JOIN declaration d USING (person_id)
  JOIN company c USING (declaration_id)
  WHERE p.full_name = 'PAMELA DEL CARMEN SALDIVIA GUERRERO'
    AND d.source_id = '1704683'
    AND c.company_rut = '76077428'
), orders AS (
  SELECT DISTINCT order_code, url, sent_date, status, route, buyer_name,
         buyer_key, amount_clp, amount_uf, timing, same_institution
  FROM declared_supply_order
  WHERE supplier_rut = '76077428'
    AND buyer_key = 'MINISTERIO PUBLICO'
    AND timing = 'during'
    AND same_institution IS TRUE
)
SELECT s.full_name, s.declaration_source_id, s.declaration_date, s.position,
       s.institution, s.legal_name, s.company_rut, s.participation_type,
       s.declared_quantity_or_percent, s.declared_value_clp, s.is_controlling,
       o.order_code, o.url, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.timing, o.same_institution
FROM subject s
JOIN orders o ON TRUE
ORDER BY o.sent_date, o.order_code;
