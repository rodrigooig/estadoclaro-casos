-- Oro meta.build_date 2026-12-08T21:18:57+00:00. Una orden por is_primary_for_person.
SELECT order_code, sent_date, status, buyer_name, amount_clp, amount_uf,
       route, url, timing, same_institution
FROM declared_supply_order JOIN person USING (person_id)
WHERE full_name = 'MIGUEL ANGEL ALVARADO RAMÍREZ'
  AND is_primary_for_person AND timing = 'during'
ORDER BY sent_date, order_code;
