-- Oro: meta.build_date 2026-12-12T02:23:16+00:00. Órdenes únicas en ventana declarada; no prueba pago ni participación al día de cada orden.
WITH ordenes AS (
 SELECT DISTINCT o.order_code,o.sent_date,o.buyer_name,o.amount_clp,o.amount_uf,o.status,o.route,o.url
 FROM declared_supply_order o JOIN person p USING(person_id)
 WHERE p.full_name='RODRIGO ALEJANDRO ARAYA MORALES' AND o.timing='during'
)
SELECT * FROM ordenes ORDER BY sent_date,order_code;
