-- ec-gold-sql; corte 2026-12-12T02:23:16+00:00
SELECT o.sent_date, o.order_code, o.buyer_name, o.supplier_rut, o.amount_clp,
       o.amount_uf, o.status, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'KARIM BIANCHI RETAMALES'
  AND o.supplier_rut = '76091475'
  AND o.is_primary_for_person AND o.timing = 'during'
ORDER BY o.sent_date, o.order_code;
