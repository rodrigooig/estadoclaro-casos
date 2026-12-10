-- Semillas; ec-gold-sql, corte meta.build_date 2026-12-08T21:18:57+00:00.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during,
       s.amount_clp_during, s.amount_uf_during, s.n_buyers
FROM declared_supply s JOIN person p USING (person_id)
WHERE s.n_orders_during >= 3 AND s.article_4_stake AND s.n_declarants <= 2
ORDER BY s.amount_clp_during DESC;

-- Detalle por código único. La tabla de cruce puede repetir una OC por declaración.
SELECT o.order_code, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, o.amount_uf, o.url, o.timing, o.same_institution
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'FELIPE KLEIN VIDAL' AND o.supplier_rut = '77319988'
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
QUALIFY row_number() OVER (PARTITION BY o.order_code ORDER BY o.declaration_id) = 1
ORDER BY o.sent_date;
