-- Oro: meta.build_date 2026-12-18T15:44:50+00:00; consultas de selección y órdenes, solo ec-gold-sql.
SELECT p.full_name, s.legal_name, s.supplier_rut, s.n_orders_during, s.n_orders_after
FROM declared_supply s JOIN person p USING(person_id)
WHERE p.full_name = 'CRISTIAN EDUARDO RONDANELLI ORREGO';

SELECT o.order_code, o.sent_date, o.status, o.route, o.tender_code,
       o.buyer_name, o.amount_clp, o.amount_uf, o.timing, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'CRISTIAN EDUARDO RONDANELLI ORREGO'
  AND o.is_primary_for_person AND o.timing = 'after_1y'
ORDER BY o.sent_date, o.order_code;
