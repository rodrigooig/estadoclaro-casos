-- Corte gold.meta.build_date: 2026-12-22T16:39:21+00:00. Uso: ec-gold-sql <archivo>.
-- Se preservan todas las filas para detectar duplicados entre declaraciones.
SELECT person_id, declaration_id, order_code, sent_date, status, route,
       buyer_name, supplier_rut, amount_clp, amount_uf, timing,
       same_institution, is_primary_for_person, url
FROM declared_supply_order
WHERE supplier_rut = '76511042'
ORDER BY sent_date, declaration_id;
