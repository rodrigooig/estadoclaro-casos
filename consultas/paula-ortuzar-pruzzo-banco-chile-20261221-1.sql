-- Oro meta.build_date 2026-12-18T15:44:50+00:00; ec-gold-sql, solo lectura.
SELECT o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.route, o.status, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'PAULA MARIA ORTUZAR PRUZZO'
  AND o.supplier_rut = '97004000' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL AND o.is_primary_for_person
ORDER BY o.amount_clp DESC;
