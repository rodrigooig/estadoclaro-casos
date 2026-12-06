-- Oro: meta.build_date 2026-12-04T19:31:03+00:00. Órdenes únicas; no sumar potenciales órdenes superpuestas.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.supplier_rut, o.amount_clp, o.amount_uf, o.url, o.timing
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MARCOS CONTRERAS ENOS'
  AND o.supplier_rut = '76155653'
  AND o.timing = 'during'
  AND o.order_code IN ('515568-273-SE23', '515568-284-SE23')
ORDER BY o.sent_date;
