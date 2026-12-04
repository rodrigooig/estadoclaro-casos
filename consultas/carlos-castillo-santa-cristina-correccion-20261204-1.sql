-- Oro: meta.build_date 2026-12-03T02:20:48+00:00. Ejecutar con ec-gold-sql.
-- Una orden única: evita multiplicar órdenes enlazadas a varias declaraciones.
WITH ordenes AS (
 SELECT DISTINCT o.order_code,o.sent_date,o.buyer_name,o.status,o.route,o.amount_clp,o.amount_uf,o.url
 FROM declared_supply_order o JOIN person p ON p.person_id=o.person_id
 WHERE p.full_name='CARLOS ALEJANDRO CASTILLO CORTES' AND o.supplier_rut='76881081'
   AND o.timing='during' AND o.exclusion_reason IS NULL
)
SELECT * FROM ordenes ORDER BY sent_date;
-- Reemplazar SELECT anterior por SELECT count(*),sum(amount_clp),sum(amount_uf) FROM ordenes;
-- La orden 953-383-SE21 fue comprobada directamente en Mercado Público y
-- no aparece en declared_supply_order en este corte. La UF del envío proviene
-- del SII para el 28-07-2021: https://www.sii.cl/valores_y_fechas/uf/uf2021.htm
-- Ejecutar por separado: SELECT round(13500000/29754.76,2) AS uf_2021,
-- 189966635+13500000 AS pesos_10, round(5186.44+13500000/29754.76,2) AS uf_10;
