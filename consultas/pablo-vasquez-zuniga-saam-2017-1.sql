-- Oro corte 2026-12-08T21:18:57+00:00; ejecutar con ec-gold-sql.
-- Granularidad: una fila por código en esta selección; verificar antes de sumar.
SELECT count(*) AS filas, count(DISTINCT o.order_code) AS ordenes,
       sum(o.amount_clp) AS pesos, round(sum(o.amount_uf),2) AS uf,
       count(*) FILTER (WHERE o.same_institution IS NULL) AS institucion_indeterminada,
       count(*) FILTER (WHERE o.same_institution = false) AS institucion_distinta
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'PABLO ANDRÉS VÁSQUEZ ZÚÑIGA'
  AND o.supplier_rut = '92048000' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL;
