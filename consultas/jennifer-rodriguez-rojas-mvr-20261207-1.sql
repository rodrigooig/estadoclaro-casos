-- ec-gold-sql; corte meta.build_date 2026-12-07T17:41:42+00:00
-- Semilla y recuento por código único; cuantías del oro son preliminares.
WITH ordenes AS (
 SELECT o.order_code, max(o.sent_date) sent_date, max(o.amount_clp) amount_clp,
        max(o.amount_uf) amount_uf, max(o.buyer_name) buyer_name
 FROM declared_supply_order o JOIN declarant d USING(person_id)
 WHERE d.full_name='JENNIFER ELEONORA RODRÍGUEZ ROJAS'
   AND o.supplier_rut='77214593' AND o.timing='during'
   AND o.is_primary_for_person AND o.exclusion_reason IS NULL
   AND o.sent_date <= DATE '2026-04-06'
 GROUP BY o.order_code
)
SELECT count(*) n, sum(amount_clp) amount_clp, sum(amount_uf) amount_uf,
       count(DISTINCT buyer_name) buyers FROM ordenes;
