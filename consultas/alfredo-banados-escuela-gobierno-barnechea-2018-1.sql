-- ec-gold-sql; corte meta.build_date 2026-12-18T15:44:50+00:00.
-- Deduplica la misma OC asociada a distintas declaraciones; no suma pagos.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name,
       o.route, o.amount_clp, o.amount_uf
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'ALFREDO EMILIO BAÑADOS LAGOS'
  AND o.supplier_rut = '76485627'
  AND o.buyer_name ILIKE '%BARNECHEA%'
ORDER BY o.sent_date;
