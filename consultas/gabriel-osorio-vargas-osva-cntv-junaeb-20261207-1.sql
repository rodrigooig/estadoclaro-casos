-- Oro, corte 2026-12-04T19:31:03+00:00. Semillas por materialidad, no prueba de caso.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.n_orders_during,s.n_buyers,s.amount_clp_during,s.n_same_institution,s.n_direct_award
FROM declared_supply s JOIN person p USING(person_id)
WHERE s.n_declarants=1 AND NOT s.is_widely_held AND s.n_orders_during>=5 AND s.amount_clp_during>100000000
ORDER BY s.amount_clp_during DESC LIMIT 40;

-- Una fila por orden elegida; no sumar con pagos ni extrapolar vigencia de cargo.
SELECT p.full_name,o.order_code,o.sent_date,o.buyer_name,o.amount_clp,o.amount_uf,o.status,o.route,o.url,o.timing
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='GABRIEL IGNACIO OSORIO VARGAS' AND o.is_primary_for_person AND o.timing='during'
ORDER BY o.order_code;
