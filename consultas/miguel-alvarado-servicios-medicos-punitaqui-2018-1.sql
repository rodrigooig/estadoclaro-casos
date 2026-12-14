-- Oro meta.build_date 2026-12-12T02:23:16+00:00. Una fila por orden atribuida.
SELECT d.source_id, d.declaration_date, d.institution, d.position,
       o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d ON d.declaration_id=o.declaration_id
WHERE p.full_name='MIGUEL ANGEL ALVARADO RAMÍREZ'
  AND o.supplier_rut='78803230' AND o.timing='during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
