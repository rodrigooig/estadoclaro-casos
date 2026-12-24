-- Oro: meta.build_date 2026-12-22T16:39:21+00:00. Una orden por código.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.buyer_name, o.same_institution, o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'DIEGO ALEJANDRO ZIERATH SILVA'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;

SELECT order_code, sent_date, status, supplier_rut, supplier_dv, buyer_name,
       amount_clp, amount_uf, is_agile, url
FROM purchase_order
WHERE supplier_rut = '77928519'
ORDER BY sent_date;
