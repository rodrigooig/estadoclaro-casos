-- Oro 2026-12-04T19:31:03+00:00. Una fila por código; la suma no representa pagos.
SELECT DISTINCT o.order_code,o.sent_date,o.status,o.route,o.amount_clp,o.amount_uf,
       o.buyer_name,o.tender_code,o.supplier_rut,o.legal_name,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='MARIO ENRIQUE RIERA NAVARRO'
  AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
