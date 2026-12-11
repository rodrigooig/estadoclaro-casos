-- ec-gold-sql; corte meta.build_date 2026-12-08T21:18:57+00:00
SELECT order_code, sent_date, amount_clp, amount_uf, buyer_name, status,
       route, timing, same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MARCO TULIO MOSSO HASBUN'
  AND o.supplier_rut = '70383600'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY sent_date, order_code;
