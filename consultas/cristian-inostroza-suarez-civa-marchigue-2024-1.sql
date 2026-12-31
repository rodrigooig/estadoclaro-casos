-- Oro de corte 2026-12-29T17:06:12+00:00. Cada fila es una orden enlazada a la ventana declarada; no prueba pago.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       o.legal_name, o.supplier_rut, o.buyer_name, o.order_code, o.sent_date,
       o.status, o.route, o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'CRISTIAN MIGUEL INOSTROZA SUAREZ'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
