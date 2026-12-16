-- Corte meta.build_date 2026-12-12T02:23:16+00:00. Ejecutar con ec-gold-sql.
SELECT DISTINCT o.order_code,o.sent_date,o.status,o.route,o.buyer_name,
       o.amount_clp,o.amount_uf,o.tender_code,o.same_institution
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='PABLO ENRIQUE GARCÍA GONZÁLEZ'
  AND o.supplier_rut='76121832' AND o.timing='during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
