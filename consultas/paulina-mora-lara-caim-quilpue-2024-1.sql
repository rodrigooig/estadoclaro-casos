-- Oro: corte meta.build_date 2026-12-12T02:23:16+00:00.
-- Grano: una orden narrable primaria por persona, durante ventana declarada.
SELECT o.order_code, o.url, o.sent_date, o.status, o.route, o.buyer_name,
       o.supplier_rut, o.amount_clp, o.amount_uf, o.same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'PAULINA ALEJANDRA MORA LARA'
  AND o.supplier_rut = '77316808' AND o.timing = 'during'
  AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
