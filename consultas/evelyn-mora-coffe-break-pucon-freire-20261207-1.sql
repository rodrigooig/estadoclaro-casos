-- Oro, meta.build_date 2026-12-04T19:31:03+00:00; una fila por OC en la ventana declarada.
SELECT o.order_code, o.sent_date, o.status, o.buyer_name, o.route, o.tender_code,
       o.amount_clp, o.amount_uf, o.url, d.source_id
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'EVELYN VIRGINIA MORA GALLEGOS'
  AND o.supplier_rut = '76494088'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;

