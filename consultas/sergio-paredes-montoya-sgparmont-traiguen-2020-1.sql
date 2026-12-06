-- ec-gold-sql; corte meta.build_date 2026-12-04T19:31:03+00:00
-- Dos órdenes únicas durante la ventana que acredita la DIP; las UF son al envío.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name,
       o.supplier_rut, o.amount_clp, o.amount_uf, o.route, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'SERGIO ANIBAL PAREDES MONTOYA'
  AND o.supplier_rut = '76940231' AND o.timing = 'during'
ORDER BY o.sent_date;
