-- Corte meta.build_date: 2026-12-08T21:18:57+00:00
-- Solo órdenes primarias de la ventana acreditada por una declaración, por comprador.
SELECT o.buyer_name, count(DISTINCT o.order_code) AS n,
       sum(o.amount_clp) AS pesos, round(sum(o.amount_uf),2) AS uf
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='DANIELA ANDREA ARECHETA BORQUEZ'
  AND o.supplier_rut='77297300' AND o.is_primary_for_person AND o.timing='during'
GROUP BY 1 ORDER BY pesos DESC;
-- Comprobación acotada por nombre de comprador; no acredita ausencia fuera de esta tabla.
SELECT order_code,sent_date,status,buyer_name,amount_clp,amount_uf,route
FROM purchase_order WHERE supplier_rut='77297300'
  AND buyer_name ILIKE '%PORTUARIA%' ORDER BY sent_date DESC;
