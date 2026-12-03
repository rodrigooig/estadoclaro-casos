-- Oro de corte 2026-12-03T02:20:48+00:00. Una fila por orden enlazada; montos no son pagos.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.route, o.tender_code, o.buyer_name, o.same_institution,
       o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'DANIEL SERGIO FELIPE LILAYU VIVANCO'
  AND o.supplier_rut = '78486930'
  AND o.order_code IN ('2144-142-SE17', '1545-2475-SE17')
  AND o.is_primary_for_person
ORDER BY o.sent_date;
