-- Oro corte meta.build_date 2026-12-18T15:44:50+00:00.
-- Una fila por orden en la selección primaria, no evidencia de pago.
SELECT o.order_code,o.sent_date,o.status,o.route,o.amount_clp,o.amount_uf,
       o.buyer_name,o.url,d.source_id,d.declaration_date,d.institution,d.position,o.same_institution
FROM declared_supply_order o JOIN declaration d USING (declaration_id)
WHERE o.person_id='11972f58fd686b99b4b5c07510eb0cbc'
  AND o.supplier_rut='76214206' AND o.timing='during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
