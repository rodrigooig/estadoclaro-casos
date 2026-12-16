-- Oro 2026-12-16T04:17:27+00:00. Una fila por orden; ventanas se superponen.
SELECT DISTINCT p.full_name, d.source_id, d.declaration_date, o.supplier_rut,
 o.legal_name, o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
 o.tender_code, o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'ANAHI MARCELA CÁRDENAS RODRÍGUEZ'
 AND o.supplier_rut = '76257910' AND o.timing = 'during'
 AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, d.declaration_date;
