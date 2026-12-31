-- Oro solo lectura; corte meta.build_date 2026-12-29T17:06:12+00:00.
-- Semilla y contexto: no suma órdenes duplicadas por declaración.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during,
       s.amount_clp_during, s.amount_uf_during, s.n_same_institution
FROM declared_supply s JOIN person p USING (person_id)
WHERE p.full_name = 'LUISA LORENA FIGUEROA CAMPUSANO';

SELECT order_code, sent_date, buyer_name, amount_clp, amount_uf, status, route
FROM purchase_order WHERE supplier_rut = '77066099' ORDER BY sent_date;

SELECT date, value, round(15000000 / value, 2) AS uf_subvencion
FROM uf_series WHERE date = DATE '2024-06-03';
