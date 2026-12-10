-- Oro meta.build_date 2026-12-08T21:18:57+00:00. Ventanas declaradas, no prueba de cargo continuo.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.same_institution, o.url, d.source_id
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'SERGIO JOSÉ SANTELICES SÓLO DE ZALDÍVAR'
  AND o.supplier_rut = '78362220' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
