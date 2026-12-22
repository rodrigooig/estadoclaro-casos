-- Órdenes únicas, proveedor y ventana de la declaración anidada.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.url
FROM purchase_order o JOIN company_nested_supply c
  ON o.supplier_rut = c.supplier_rut
 AND o.sent_date >= c.window_start AND o.sent_date < c.window_end
WHERE c.person_id = 'f12bef9a4e3b5f15775a341aa38b97f4'
  AND c.supplier_rut = '93281000' AND c.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
