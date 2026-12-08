-- Oro meta.build_date 2026-12-07T17:41:42+00:00. Una fila por OC primaria en ventana.
SELECT o.order_code,o.sent_date,o.status,o.buyer_name,o.route,o.tender_code,
       o.amount_clp,o.amount_uf,o.same_institution,o.url
FROM declared_supply_order o
WHERE o.person_id='549a40c68fe4dc2e82d1d22384801d04'
  AND o.supplier_rut='76405683'
  AND o.timing='during' AND o.is_primary_for_person
ORDER BY o.sent_date;
