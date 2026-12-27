-- Oro corte 2026-12-25T16:26:28+00:00. La etiqueta timing no acredita vigencia efectiva.
SELECT p.full_name, d.source_id, d.declaration_date, d.declaration_type,
       d.start_date, d.end_date, d.position, o.order_code, o.url, o.sent_date,
       o.status, o.route, o.buyer_name, o.supplier_rut, o.amount_clp,
       o.amount_uf, o.timing, o.same_institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'FREDDY OMAR GUTIERREZ TORRES'
  AND o.order_code IN ('741-299-SE22','741-398-SE22','741-407-SE22')
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
