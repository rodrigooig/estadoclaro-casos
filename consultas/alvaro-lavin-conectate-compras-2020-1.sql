-- Oro corte 2026-12-04T19:31:03+00:00; semilla: sociedades de un declarante con compras recurrentes a otros compradores.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.n_orders_during,s.n_buyers,s.n_same_institution,s.amount_clp_during,s.n_direct_award,s.name_similarity
FROM declared_supply s JOIN person p USING(person_id)
WHERE s.n_declarants=1 AND s.article_4_stake AND s.n_orders_during>=3 AND s.n_same_institution=0 AND s.name_similarity>=0.9
ORDER BY s.amount_clp_during DESC LIMIT 45;
