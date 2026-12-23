-- ec-gold-sql, corte 2026-12-22T16:39:21+00:00; una fila por OC.
SELECT DISTINCT o.order_code, o.sent_date, o.supplier_rut, o.legal_name,
       o.buyer_name, o.status, o.route, o.amount_clp, o.amount_uf,
       o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'ERICK ANTONIO CASTILLO NÚÑEZ'
  AND o.supplier_rut = '77232750'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
  AND o.is_primary_for_person
ORDER BY o.sent_date;
