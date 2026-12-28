-- Oro: corte meta.build_date 2026-12-25T16:26:28+00:00. Resumen exploratorio, no acredita titularidad efectiva.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.supplier_dv,s.name_similarity,s.amount_clp_during,s.amount_uf_during,s.n_orders_during,s.n_buyers,s.n_same_institution,s.article_4_stake
FROM declared_supply s JOIN person p USING(person_id)
WHERE p.full_name='SERGIO RAFAEL FRANCISCO BORDOLI VERGARA' AND s.supplier_rut='77261280';
