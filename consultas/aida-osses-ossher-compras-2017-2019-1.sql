-- Oro de solo lectura: meta.build_date 2026-12-12T02:23:16+00:00
-- Una fila por código y atributos; no suma las ventanas solapadas.
WITH ordenes AS (
 SELECT DISTINCT o.order_code,o.sent_date,o.status,o.route,o.buyer_name,
 o.amount_clp,o.amount_uf,o.same_institution,o.url
 FROM declared_supply_order o JOIN person p USING(person_id)
 WHERE p.full_name='AIDA INES OSSES HERRERA'
 AND o.supplier_rut='78816220' AND o.timing='during'
)
SELECT * FROM ordenes ORDER BY sent_date;
