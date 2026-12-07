-- Oro solo con ec-gold-sql; corte 2026-12-07T17:41:42+00:00.
-- Una fila por orden narrable durante ventanas acreditadas; NULL no es false.
SELECT o.order_code, o.url, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.tender_code
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'JACQUES ROUX VIDAL' AND o.supplier_rut = '77609980'
  AND o.timing = 'during' AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
