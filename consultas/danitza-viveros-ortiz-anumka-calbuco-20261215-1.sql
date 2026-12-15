-- Oro ec-gold-sql; corte meta.build_date 2026-12-12T02:23:16+00:00.
SELECT d.full_name, o.sent_date, o.order_code, o.buyer_name, o.status,
       o.route, o.amount_clp, o.amount_uf, o.timing, o.same_institution, o.url
FROM declared_supply_order o JOIN declarant d USING (person_id)
WHERE d.person_id = '752720989f14c222ed3ee553521259f3'
  AND o.is_primary_for_person
ORDER BY o.sent_date;
