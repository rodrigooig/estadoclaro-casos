-- Oro meta.build_date 2026-12-08T21:18:57+00:00; ejecutar con ec-gold-sql
SELECT p.full_name, d.source_id, d.declaration_date, d.institution, d.position,
       o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.route, o.status, o.url, o.same_institution
FROM declared_supply_order o
JOIN person p ON p.person_id = o.person_id
JOIN declaration d ON d.declaration_id = o.declaration_id
WHERE p.full_name = 'MAURICIO ALEJANDRO RUIZ HERMOSILLA'
  AND o.supplier_rut = '76288910'
  AND o.exclusion_reason IS NULL AND o.timing = 'during'
ORDER BY o.sent_date;

-- Agregado solo si una fila por orden; contrastar detalle anterior.
SELECT COUNT(DISTINCT o.order_code) AS ordenes, SUM(o.amount_clp) AS pesos,
       ROUND(SUM(o.amount_uf), 2) AS uf, COUNT(DISTINCT o.buyer_name) AS compradores,
       COUNT(*) FILTER (WHERE o.same_institution) AS mismo_organismo
FROM declared_supply_order o JOIN person p ON p.person_id = o.person_id
WHERE p.full_name = 'MAURICIO ALEJANDRO RUIZ HERMOSILLA'
  AND o.supplier_rut = '76288910' AND o.exclusion_reason IS NULL AND o.timing = 'during';
