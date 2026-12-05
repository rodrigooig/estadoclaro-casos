-- Corte gold meta.build_date 2026-12-04T19:31:03+00:00. Una fila por orden vinculada a la declaración acreditante; comprobar duplicados.
SELECT count(*) AS filas, count(DISTINCT x.order_code) AS ordenes,
       sum(x.amount_clp) AS pesos_nominales, round(sum(x.amount_uf),2) AS uf_fecha,
       count(DISTINCT x.buyer_name) AS compradores,
       count(*) FILTER (WHERE x.same_institution IS TRUE) AS misma_institucion,
       count(*) FILTER (WHERE x.same_institution IS NULL) AS indeterminada,
       min(x.sent_date) AS primera, max(x.sent_date) AS ultima
FROM declared_supply_order x JOIN person p ON x.person_id=p.person_id
WHERE p.full_name='SEBASTIAN IGNACIO ALVAREZ PEREZ'
  AND x.timing='during' AND x.exclusion_reason IS NULL;

SELECT x.buyer_name, count(*) AS n, sum(x.amount_clp) AS pesos_nominales,
       round(sum(x.amount_uf),2) AS uf_fecha
FROM declared_supply_order x JOIN person p ON x.person_id=p.person_id
WHERE p.full_name='SEBASTIAN IGNACIO ALVAREZ PEREZ'
  AND x.timing='during' AND x.exclusion_reason IS NULL
GROUP BY x.buyer_name ORDER BY pesos_nominales DESC;
