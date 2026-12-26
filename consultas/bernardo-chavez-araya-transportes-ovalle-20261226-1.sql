SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
       o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = o.person_id
WHERE o.person_id = '07c77afdda406ed4372dd4b8c951dd77'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
