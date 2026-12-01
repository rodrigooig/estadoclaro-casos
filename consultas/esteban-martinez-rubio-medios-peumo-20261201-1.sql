SELECT o.order_code, o.url, o.sent_date, o.status, o.route,
       o.is_direct_award, o.is_agile, o.tender_code, o.buyer_name,
       o.amount_clp, o.main_rubro, o.timing, o.same_institution,
       o.amount_clp / uf.value AS amount_uf
FROM declared_supply_order o
JOIN uf_series uf ON uf.date = o.sent_date
WHERE o.person_id = (
  SELECT person_id FROM person
  WHERE full_name = 'ESTEBAN GREGORIO MARTÍNEZ RUBIO'
)
  AND o.same_institution = true
ORDER BY o.sent_date;
