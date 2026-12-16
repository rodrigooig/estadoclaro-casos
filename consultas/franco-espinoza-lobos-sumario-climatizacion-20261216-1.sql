-- Oro: corte 2026-12-16T04:17:27+00:00. Orden concreta, comparación con fuente viva.
SELECT o.sent_date, o.order_code, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'FRANCO ISRAEL ESPINOZA LOBOS'
  AND o.order_code = '2490-100-SE21';

-- Solo nombres explícitos; no excluye otras grafías o nexos institucionales.
SELECT DISTINCT o.buyer_name, o.same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'FRANCO ISRAEL ESPINOZA LOBOS'
  AND o.supplier_rut = '76183919' AND o.timing = 'during'
  AND (o.buyer_name ILIKE '%JUDICIAL%'
       OR o.buyer_name ILIKE '%CORPORACION ADMINISTRATIVA%');
