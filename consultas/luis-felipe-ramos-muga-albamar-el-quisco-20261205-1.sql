-- Corte meta.build_date: 2026-12-04T19:31:03+00:00. Ejecutar con ec-gold-sql.
-- Cada fila es una OC del período acreditado; is_primary evita repetir ventanas.
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       amount_clp, amount_uf, same_institution, url
FROM declared_supply_order
WHERE person_id = 'ccf030396e4fe7056f676783af1b060a'
  AND timing = 'during' AND exclusion_reason IS NULL
  AND buyer_name = 'I MUNICIPALIDAD DE EL QUISCO'
  AND is_primary_for_person
ORDER BY sent_date;
