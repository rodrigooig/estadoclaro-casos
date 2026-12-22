-- Corte meta.build_date 2026-12-18T15:44:50+00:00. Órdenes únicas por código; la ventana de declaración no prueba titularidad continua.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name, o.route,
       o.amount_clp, o.amount_uf, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'TOMÁS ECHIBURU ALTAMIRANO' AND o.supplier_rut = '76643475'
ORDER BY o.sent_date;

SELECT order_code, sent_date, status, buyer_name, route, tender_code, amount_clp,
       amount_uf, currency, url
FROM purchase_order WHERE supplier_rut = '76643475' ORDER BY sent_date;
