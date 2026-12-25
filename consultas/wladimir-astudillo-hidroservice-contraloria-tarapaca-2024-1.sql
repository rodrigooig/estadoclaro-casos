-- Corte: 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
SELECT DISTINCT p.full_name, d.source_id, d.declaration_date, d.start_date,
       d.position, d.institution, c.legal_name, c.company_rut,
       c.type, c.quantity, c.is_controlling, o.buyer_name, o.order_code,
       o.sent_date, o.amount_clp, o.amount_uf, o.route, o.status, o.tender_code, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
JOIN company c ON c.declaration_id = o.declaration_id AND c.asset_id = o.asset_id
WHERE p.full_name ILIKE '%ASTUDILLO CASTILLO%'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
