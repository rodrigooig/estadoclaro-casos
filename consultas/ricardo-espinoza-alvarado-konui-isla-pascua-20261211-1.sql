-- Oro corte meta.build_date 2026-12-08T21:18:57+00:00. Semillas, no prueba primaria.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during,
       s.n_buyers, round(s.amount_clp_during) AS monto,
       s.n_same_institution, s.n_direct_award
FROM declared_supply s JOIN person p USING(person_id)
WHERE s.article_4_stake AND s.n_orders_during >= 5 AND s.n_buyers >= 3
  AND s.name_similarity > .65
ORDER BY s.amount_clp_during DESC LIMIT 40;
