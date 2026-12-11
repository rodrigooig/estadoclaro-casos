SELECT p.full_name,d.source_id,d.declaration_date,d.start_date,d.institution,d.position,o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.status,o.buyer_name,o.same_institution,o.route,o.tender_code,o.amount_clp,o.amount_uf,o.url
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name='MARÍA ALEJANDRA TRINIDAD TORRES VÁSQUEZ' AND o.supplier_rut='76405870' AND o.timing='during' AND o.exclusion_reason IS NULL ORDER BY o.sent_date;
