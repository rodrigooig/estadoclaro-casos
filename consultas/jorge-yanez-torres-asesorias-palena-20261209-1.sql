-- Oro: meta.build_date = 2026-12-08T21:18:57+00:00. Una orden por código; sin restringir a timing=during: otras declaraciones pueden acreditar actividad distinta.
SELECT o.order_code, o.sent_date, o.buyer_name, o.supplier_rut,
       o.amount_clp, o.amount_uf, o.status, o.route, o.timing, o.same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'JORGE MARTIN ALEJANDRO YAÑEZ TORRES'
  AND o.supplier_rut = '77560166' AND o.is_primary_for_person
ORDER BY o.sent_date;
