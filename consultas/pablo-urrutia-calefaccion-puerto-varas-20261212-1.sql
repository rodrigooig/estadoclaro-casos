-- Oro meta.build_date 2026-12-12T02:23:16+00:00. Órdenes únicas vinculadas a la declaración que las acredita; no prueba pago ni intervención.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       o.legal_name, o.supplier_rut, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
WHERE o.person_id = '9a88cb841a9cd3a36dbfe0d7950fa1bc'
  AND o.supplier_rut = '76119081'
  AND o.is_primary_for_person AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
