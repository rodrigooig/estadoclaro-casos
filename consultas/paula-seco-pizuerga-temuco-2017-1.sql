-- Oro: meta.build_date 2026-12-12T02:23:16+00:00. La ventana es declarativa, no prueba continuidad.
SELECT o.order_code,o.sent_date,o.status,o.legal_name,o.supplier_rut,
 o.buyer_name,o.amount_clp,o.amount_uf,o.route,o.url,o.same_institution,
 d.source_id,d.declaration_date,d.position,d.institution
FROM declared_supply_order o JOIN declaration d USING (declaration_id)
WHERE o.person_id='12ec4338f702f583b91e0ab1050aa5eb'
 AND o.timing='during' AND o.exclusion_reason IS NULL AND o.is_primary_for_person
ORDER BY o.sent_date;
