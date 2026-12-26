-- Oro: meta.build_date 2026-12-25T16:26:28+00:00. Semillas: no es universo completo.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during,
       s.amount_clp_during, s.amount_uf_during, s.n_same_institution,
       s.n_direct_award, s.n_buyers
FROM declared_supply s JOIN person p USING (person_id)
WHERE s.article_4_stake AND s.n_orders_during >= 3 AND NOT s.is_widely_held
ORDER BY s.amount_clp_during DESC;

-- Detalle: no sumar otra vez por declaraciones o ítems.
SELECT o.sent_date, o.order_code, o.buyer_name, o.amount_clp, o.amount_uf,
       o.route, o.status, o.tender_code, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'MARCELO JULIAN VILLENA CHAMORRO'
  AND o.supplier_rut = '76360890' AND o.timing = 'during'
ORDER BY o.sent_date, o.order_code;
