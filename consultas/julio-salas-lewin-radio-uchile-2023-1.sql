-- Oro: corte 2026-12-07T17:41:42+00:00. Órdenes únicas vinculadas a declaraciones.
SELECT o.sent_date, o.order_code, o.buyer_name, o.amount_clp, o.amount_uf,
       o.route, o.status, o.url, d.source_id, d.position, d.withdrawn_on
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id=o.person_id
WHERE p.full_name='JULIO SALAS GUTIERREZ' AND o.supplier_rut='76066783'
  AND o.is_primary_for_person AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
