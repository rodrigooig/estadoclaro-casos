-- Oro: meta.build_date 2026-12-08T21:18:57+00:00; ejecutar con ec-gold-sql.
-- El detalle deja verificar deduplicación, estado y clasificación institucional.
SELECT o.sent_date, o.order_code, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'RODOLFO ARTURO CEPEDA MARÍN'
  AND o.supplier_rut = '76533191'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date, o.order_code;
