-- Oro meta.build_date 2026-12-29T17:06:12+00:00; ec-gold-sql, solo lectura.
-- Los pares declaración/orden pueden repetirse; DISTINCT evita doble conteo.
SELECT DISTINCT p.full_name, o.order_code, o.sent_date, o.status, o.route,
       o.buyer_name, o.amount_clp, o.amount_uf, o.url, o.timing
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name = 'DARWIN GUSTAVO CONTRERAS PIDERIT'
ORDER BY o.sent_date;
