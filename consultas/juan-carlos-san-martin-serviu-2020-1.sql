-- Corte gold: 2026-12-22T16:39:21+00:00. ec-gold-sql consultas/juan-carlos-san-martin-serviu-2020-1.sql
-- Cruce limitado a la persona: no representa todas las compras de sus posibles RUT.
SELECT declaration_id, legal_name, supplier_rut, order_code, sent_date, status, route,
       amount_clp, amount_uf, buyer_name, timing, same_institution, is_primary_for_person, url
FROM declared_supply_order
WHERE person_id = 'bcdcf7887375ef32b3d0cc7190e26383'
ORDER BY sent_date;
