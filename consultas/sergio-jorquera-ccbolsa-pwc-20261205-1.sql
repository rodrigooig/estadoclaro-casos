-- ec-gold-sql; corte meta.build_date 2026-12-04T19:31:03+00:00
-- La coincidencia de RUT es una semilla, no prueba identidad societaria.
SELECT s.person_id, s.supplier_rut, s.supplier_dv, s.legal_name,
       s.supplier_name, s.name_similarity, s.n_orders_during,
       s.amount_clp_during, s.amount_uf_during
FROM declared_supply s JOIN person p USING (person_id)
WHERE p.full_name = 'SERGIO PABLO JORQUERA ESPINOZA';

SELECT DISTINCT o.order_code, o.sent_date, o.buyer_name, o.status,
       o.amount_clp, o.amount_uf, o.route, o.tender_code, o.same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'SERGIO PABLO JORQUERA ESPINOZA'
  AND o.timing = 'during'
ORDER BY o.sent_date;
