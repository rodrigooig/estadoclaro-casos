-- Oro de EstadoClaro; corte 2026-12-12T02:23:16+00:00.
SELECT d.declaration_date, d.start_date, d.institution, d.position, d.source_id,
       o.supplier_rut, o.legal_name, o.order_code, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.timing,
       o.same_institution, o.url
FROM declared_supply_order o
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = o.person_id
WHERE p.full_name = 'JONATHAN ANDRÉS CARCAMO GOMEZ'
  AND o.is_primary_for_person
ORDER BY o.sent_date;

SELECT p.full_name, s.legal_name, s.supplier_rut, s.supplier_dv,
       s.n_orders_during, s.n_buyers, s.n_same_institution,
       s.amount_clp_during, s.amount_uf_during
FROM declared_supply s JOIN person p USING (person_id)
WHERE p.full_name = 'JONATHAN ANDRÉS CARCAMO GOMEZ';
