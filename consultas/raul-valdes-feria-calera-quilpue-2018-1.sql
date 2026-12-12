-- Oro: meta.build_date 2026-12-12T02:23:16+00:00. La ventana no prueba cargo vigente.
SELECT p.full_name,d.source_id,d.declaration_date,d.declaration_type,d.position,
       o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.status,o.buyer_name,
       o.amount_clp,o.amount_uf,o.route,o.same_institution,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='RAÚL PATRICIO VALDÉS ALDUNATE'
  AND o.supplier_rut='92469000' AND o.timing='during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date,o.order_code;
