-- Oro meta.build_date 2026-12-16T04:17:27+00:00; una fila por OC primaria.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.supplier_rut, o.legal_name, o.amount_clp, o.amount_uf,
       o.same_institution, o.url, d.source_id
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'MAGALY MALVINA MILLA MONTAÑO'
  AND o.supplier_rut = '76427324' AND o.timing = 'during'
  AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
