-- Oro de EstadoClaro, meta.build_date 2026-12-04T19:31:03+00:00.
-- Órdenes narrables asociadas a la sociedad; revisar estado y ruta en primaria.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.url, o.same_institution, d.source_id, d.position
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'MARTA PILAR BRAVO SALINAS'
  AND o.supplier_rut = '76536837' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
