-- Oro meta.build_date 2026-12-04T19:31:03+00:00; ejecutar con ec-gold-sql.
-- Solo órdenes primarias, no excluidas, en ventana acreditada por declaración; no prueban pago.
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       amount_clp, amount_uf, same_institution, url
FROM declared_supply_order
WHERE person_id IN (SELECT person_id FROM person WHERE full_name = 'MIRIAM PILAR WERNER SÁNCHEZ')
  AND supplier_rut = '76843469' AND timing = 'during'
  AND exclusion_reason IS NULL AND is_primary_for_person
ORDER BY sent_date, order_code;

SELECT count(*) AS filas, count(DISTINCT order_code) AS ordenes,
       sum(amount_clp) AS monto_clp, round(sum(amount_uf), 2) AS monto_uf,
       count(DISTINCT buyer_key) AS compradores,
       count(*) FILTER (WHERE same_institution) AS misma_institucion,
       count(*) FILTER (WHERE same_institution IS NULL) AS indeterminadas
FROM declared_supply_order
WHERE person_id IN (SELECT person_id FROM person WHERE full_name = 'MIRIAM PILAR WERNER SÁNCHEZ')
  AND supplier_rut = '76843469' AND timing = 'during'
  AND exclusion_reason IS NULL AND is_primary_for_person;
