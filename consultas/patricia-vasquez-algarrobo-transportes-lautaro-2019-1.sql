-- Corte gold meta.build_date 2026-12-25T16:26:28+00:00. La ventana del modelo no prueba vigencia de cargo o tenencia.
SELECT count(DISTINCT o.order_code) AS ordenes,
       sum(o.amount_clp) AS pesos, round(sum(o.amount_uf),2) AS uf,
       count(DISTINCT o.buyer_key) AS compradores,
       count(*) FILTER (WHERE o.same_institution) AS misma_institucion
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='PATRICIA GABRIELA DEL CARMEN VÁSQUEZ SÁNCHEZ'
  AND o.supplier_rut='96826050' AND o.timing='during' AND o.exclusion_reason IS NULL;
