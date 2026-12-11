-- Semillas; sumas descriptivas solo, antes de la primera cesión notariada.
-- No confundir same_institution NULL con falso; muestra no equivale a todos los proveedores.
SELECT p.full_name, o.supplier_rut, count(DISTINCT o.order_code) n,
       sum(o.amount_clp) monto_clp, round(sum(o.amount_uf),2) monto_uf
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='MONICA VALESKA SOTO SILVA' AND o.supplier_rut='76007279'
  AND o.timing='during' AND o.exclusion_reason IS NULL
  AND o.sent_date < DATE '2021-07-21'
GROUP BY ALL;
