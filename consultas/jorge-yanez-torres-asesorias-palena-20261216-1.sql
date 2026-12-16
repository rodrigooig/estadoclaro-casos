-- Oro: meta.build_date 2026-12-16T04:17:27+00:00; ec-gold-sql <archivo>.
-- Una fila por orden en ventana que acredita declaración; NULL no es mismo organismo.
SELECT p.full_name, o.order_code, o.sent_date, o.buyer_name,
       o.amount_clp, o.amount_uf, o.status, o.route, o.same_institution, o.url
FROM declared_supply_order o
JOIN declarant p USING (person_id)
WHERE p.full_name = 'JORGE MARTIN ALEJANDRO YAÑEZ TORRES'
  AND o.supplier_rut = '77560166'
  AND o.timing = 'during' AND o.is_primary_for_person
ORDER BY o.sent_date;
