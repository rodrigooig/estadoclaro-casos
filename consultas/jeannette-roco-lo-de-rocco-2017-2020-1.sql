-- Oro 2026-12-12T02:23:16+00:00; una fila por código y declaración en esta selección.
SELECT p.full_name,d.source_id,d.declaration_date,d.institution,d.position,
       o.order_code,o.sent_date,o.amount_clp,o.amount_uf,o.route,o.status,
       o.buyer_name,o.same_institution,o.url,o.supplier_rut,o.legal_name
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='JEANNETTE ALEJANDRA ROCO RAMÍREZ'
  AND o.supplier_rut='76200124' AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
