-- Oro de solo lectura, meta.build_date 2026-12-08T21:18:57+00:00
-- Grano de salida: una orden por persona, sociedad y declaración acreditante.
SELECT o.order_code, o.sent_date, o.status, o.route, o.amount_clp, o.amount_uf,
       o.buyer_name, o.same_institution, o.url, d.source_id
FROM declared_supply_order o
JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'NESTOR JOFRE MUÑOZ'
  AND o.supplier_rut = '76279899' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
