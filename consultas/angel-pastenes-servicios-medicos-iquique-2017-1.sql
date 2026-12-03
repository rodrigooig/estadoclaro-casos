-- Oro: meta.build_date 2026-12-03T02:20:48+00:00. Ejecutar con ec-gold-sql.
-- Una fila por orden verificada: comparar COUNT(*) con COUNT(DISTINCT).
SELECT COUNT(*) AS n_filas, COUNT(DISTINCT o.order_code) AS n_codigos,
       COUNT(DISTINCT o.buyer_name) AS compradores,
       ROUND(SUM(o.amount_clp), 0) AS monto_clp,
       ROUND(SUM(o.amount_uf), 2) AS monto_uf,
       MIN(o.sent_date) AS primera, MAX(o.sent_date) AS ultima
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'ANGEL ANTONIO PASTENES PASTENE'
  AND o.supplier_rut = '99545870' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL;

SELECT o.order_code, o.sent_date, o.status, o.buyer_name, o.route,
       o.amount_clp, o.amount_uf, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'ANGEL ANTONIO PASTENES PASTENE'
  AND o.supplier_rut = '99545870' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.amount_clp DESC;
