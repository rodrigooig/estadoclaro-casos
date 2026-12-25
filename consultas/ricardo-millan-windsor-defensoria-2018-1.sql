-- Oro: meta.build_date 2026-12-22T16:39:21+00:00. ec-gold-sql <archivo>
SELECT o.order_code, o.sent_date, o.status, o.supplier_rut, o.legal_name,
       o.buyer_name, o.route, o.amount_clp, o.amount_uf, o.timing,
       o.same_institution, o.url
FROM declared_supply_order o JOIN declarant d USING (person_id)
WHERE d.person_id = '88262e68c4770073defa17cbfe06d392'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
