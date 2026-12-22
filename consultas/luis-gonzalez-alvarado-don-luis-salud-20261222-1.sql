-- Oro: meta.build_date 2026-12-18T15:44:50+00:00.
-- Una fila por orden de la sociedad; timing acredita ventana declarada, no titularidad continua.
SELECT o.order_code, o.url, o.sent_date, o.status, o.route, o.amount_clp,
       o.amount_uf, o.same_institution, o.buyer_name, d.source_id,
       d.declaration_date, d.institution, d.position, o.legal_name, o.supplier_rut
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'LUIS ALBERTO GONZALEZ ALVARADO'
  AND o.supplier_rut = '78869030'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
