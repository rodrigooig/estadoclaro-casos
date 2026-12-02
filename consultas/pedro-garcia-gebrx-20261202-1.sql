-- Pista: Pedro Enrique García Muñoz / Comercializadora e Importadora Gebrax Ltda.
-- Oro leído únicamente mediante ec-gold-sql. Corte: meta.build_date 2026-11-27T21:06:24+00:00.
-- Identidad y participación declarada por fuente_id 5113707; proveedor se enlaza por RUT.
SELECT
  p.full_name,
  d.source_id,
  d.declaration_date,
  d.position,
  d.institution,
  d.start_date,
  c.legal_name,
  c.company_rut,
  c.type,
  c.quantity,
  c.is_controlling,
  c.value_clp
FROM declaration d
JOIN person p USING (person_id)
JOIN company c USING (declaration_id)
WHERE p.full_name = 'PEDRO ENRIQUE GARCIA MUÑOZ'
  AND c.company_rut = '76078271'
ORDER BY d.declaration_date DESC;

-- Resumen de órdenes y coincidencia con el organismo declarado.
SELECT
  ds.supplier_rut,
  ds.legal_name,
  ds.n_orders_during,
  ds.n_orders_after,
  ds.n_orders_excluded,
  ds.n_buyers,
  ds.n_same_institution,
  ds.n_direct_award,
  ds.n_agile,
  ds.amount_clp_during,
  ds.amount_uf_during
FROM declared_supply ds
JOIN person p USING (person_id)
WHERE p.full_name = 'PEDRO ENRIQUE GARCIA MUÑOZ'
  AND ds.supplier_rut = '76078271';

-- La única orden que el oro clasifica como del mismo organismo.
SELECT
  o.order_code,
  o.url,
  o.sent_date,
  o.status,
  o.route,
  o.is_agile,
  o.buyer_name,
  o.amount_clp,
  o.amount_uf,
  o.timing,
  o.same_institution,
  d.source_id,
  d.declaration_date,
  d.position,
  d.institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'PEDRO ENRIQUE GARCIA MUÑOZ'
  AND o.supplier_rut = '76078271'
  AND o.same_institution IS TRUE
ORDER BY o.sent_date;
