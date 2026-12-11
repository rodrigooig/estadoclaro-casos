-- Oro, corte meta.build_date 2026-12-08T21:18:57+00:00.
-- is_primary_for_person evita repetir una OC por declaraciones; during es ventana declarada, no prueba de permanencia del cargo ni de tenencia continua.
SELECT timing, buyer_name, count(DISTINCT order_code) AS ordenes,
       round(sum(amount_clp), 0) AS pesos, round(sum(amount_uf), 2) AS uf
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'EVELYN VIRGINIA MORA GALLEGOS'
  AND o.supplier_rut = '76494088' AND o.is_primary_for_person
GROUP BY timing, buyer_name ORDER BY timing, buyer_name;
