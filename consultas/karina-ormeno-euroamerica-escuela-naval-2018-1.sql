-- ec-gold-sql; meta.build_date 2026-12-22T16:39:21+00:00
-- Una fila por orden primaria para esta persona y proveedor.
SELECT p.full_name,d.source_id,d.declaration_date,d.position,d.institution,
       c.legal_name,c.company_rut,c.type,c.quantity,c.is_controlling,c.value_clp,
       o.order_code,o.sent_date,o.buyer_name,o.amount_clp,o.amount_uf,o.route,o.status,o.url
FROM declared_supply_order o
JOIN declarant p USING(person_id)
JOIN declaration d ON d.declaration_id=o.declaration_id
JOIN company c ON c.declaration_id=o.declaration_id AND c.asset_id=o.asset_id
WHERE p.full_name='KARINA IRENE ORMEÑO SOTO'
  AND o.supplier_rut='99279000' AND o.is_primary_for_person
  AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
-- UF para el valor declarado en la fecha de la DIP:
SELECT d.source_id,d.declaration_date,c.value_clp,u.value AS uf,
       round(c.value_clp/u.value,2) AS valor_uf
FROM company c JOIN declaration d USING(declaration_id)
JOIN uf_series u ON u.date=d.declaration_date
WHERE d.source_id='5013694' AND c.company_rut='99279000';
