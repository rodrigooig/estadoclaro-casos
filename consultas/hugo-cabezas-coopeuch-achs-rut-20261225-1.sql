-- ec-gold-sql; corte 2026-12-22T16:39:21+00:00.
-- Un registro por orden narrable; RUT del oro sin DV, validar contra fuente primaria.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.supplier_rut, o.legal_name, o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'HUGO ALFONSO CABEZAS IBARRA'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
-- Agregados de esas mismas filas; no son titularidad ni pagos comprobados.
SELECT count(DISTINCT o.order_code) AS ordenes, count(DISTINCT o.buyer_name) AS compradores,
       sum(o.amount_clp) AS pesos_nominales, round(sum(o.amount_uf),2) AS uf_fechas
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'HUGO ALFONSO CABEZAS IBARRA'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL;
