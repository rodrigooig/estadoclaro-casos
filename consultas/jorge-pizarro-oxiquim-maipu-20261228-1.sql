-- Oro: corte 2026-12-25T16:26:28+00:00; orden única, moneda original y conversión de la fuente.
SELECT p.full_name,d.source_id,d.declaration_date,d.institution,d.position,
 o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.status,o.route,
 o.buyer_name,o.same_institution,po.currency,po.declared_amount,po.amount_clp,po.amount_uf,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id) JOIN purchase_order po USING(order_code)
WHERE p.full_name='JORGE RODRIGO PIZARRO GARAY'
  AND o.supplier_rut='80326500' AND o.order_code='2770-245-TD26'
  AND o.timing='during' AND o.is_primary_for_person;
