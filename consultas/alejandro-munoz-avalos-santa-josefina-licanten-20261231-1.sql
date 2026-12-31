-- Oro meta.build_date 2026-12-29T17:06:12+00:00; una fila por orden atribuida.
SELECT p.full_name, d.declaration_date, d.source_id, d.institution, d.position,
       o.order_code, o.url, o.sent_date, o.buyer_name, o.status, o.route,
       o.tender_code, o.legal_name, o.supplier_rut, o.amount_clp, o.amount_uf,
       o.same_institution
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'ALEJANDRO AGUSTÍN MUÑOZ ÁVALOS'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
