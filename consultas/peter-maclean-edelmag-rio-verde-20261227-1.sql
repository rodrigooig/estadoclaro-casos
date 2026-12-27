-- Corte: meta.build_date 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.supplier_dv,
       s.n_orders_during, s.amount_clp_during, s.amount_uf_during,
       s.n_buyers, s.n_same_institution, s.is_controlling, s.is_widely_held,
       (SELECT count(*) FROM purchase_order po WHERE po.supplier_rut = s.supplier_rut
         AND (upper(po.buyer_name) LIKE '%RIO VERDE%' OR upper(po.buyer_name) LIKE '%RÍO VERDE%')) AS ordenes_rio_verde,
       (SELECT count(*) FROM declared_supply_order o WHERE o.person_id = s.person_id AND o.supplier_rut = s.supplier_rut) AS detalle_atribuido
FROM declared_supply s JOIN person p USING (person_id)
WHERE p.full_name = 'PETER HENRY MACLEAN MUÑOZ' AND s.supplier_rut = '88221200';
