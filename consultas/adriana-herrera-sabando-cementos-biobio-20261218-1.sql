-- Oro corte 2026-12-18T15:44:50+00:00. Una fila por orden narrable primaria.
SELECT o.order_code, o.url, o.sent_date, o.status, o.route, o.amount_clp, o.amount_uf,
       o.buyer_name, o.same_institution, d.source_id, d.declaration_date, d.institution, d.position
FROM declared_supply_order o JOIN declaration d USING (declaration_id)
WHERE o.person_id='b8b789192818ca2e5ec6441acfe750e2'
  AND o.supplier_rut='91755000' AND o.timing='during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
