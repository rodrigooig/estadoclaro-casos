-- Corte oro 2026-12-08T21:18:57+00:00; deduplicar por OC antes de sumar.
WITH ordenes AS (
 SELECT DISTINCT o.order_code,o.url,o.sent_date,o.status,o.route,o.buyer_name,
 o.amount_clp,o.amount_uf,o.same_institution,o.supplier_rut
 FROM declared_supply_order o JOIN person p USING(person_id)
 WHERE p.full_name='ENZO JOSE REDOLFI GONZALEZ' AND o.supplier_rut='12804515'
 AND o.timing='during' AND o.exclusion_reason IS NULL
)
SELECT * FROM ordenes ORDER BY sent_date;
