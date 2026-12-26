-- Oro 2026-12-25T16:26:28+00:00; semillas: más de un declarante, posibles compras.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.n_declarants,s.n_orders_during,s.n_buyers,s.amount_clp_during,s.n_direct_award,s.name_similarity
FROM declared_supply s JOIN person p USING(person_id)
WHERE s.n_orders_during>=2 AND s.n_same_institution=0 AND s.n_declarants BETWEEN 2 AND 5 AND s.name_similarity>=0.8
ORDER BY s.amount_clp_during DESC LIMIT 35;
