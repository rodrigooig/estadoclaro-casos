-- Oro: meta.build_date 2026-12-18T15:44:50+00:00; ec-gold-sql.
-- Una fila por orden en la ventana acreditada; no sumar otras ventanas.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.url, o.sent_date,
       o.status, o.route, o.is_agile, o.amount_clp, o.amount_uf,
       o.buyer_name, o.same_institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'JOHN GERARDO SILVA CARRASCO'
  AND o.supplier_rut = '77762321' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
