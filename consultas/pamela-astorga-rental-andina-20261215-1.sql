-- Oro meta.build_date 2026-12-12T02:23:16+00:00. Ejecutar con ec-gold-sql.
-- Una fila por OC primaria en la ventana de la declaración; excluir canceladas.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.supplier_rut, o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'PAMELA CECILIA ASTORGA PÁEZ'
  AND o.supplier_rut = '76466618' AND o.timing = 'during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
