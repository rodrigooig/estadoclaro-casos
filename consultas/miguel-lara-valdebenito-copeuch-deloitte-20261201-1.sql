-- Pista: MIGUEL ALEJANDRO LARA VALDEBENITO, DIP 1227185 y RUT proveedor 80.276.200.
-- Gold de solo lectura; build_date = 2026-11-27T21:06:24+00:00.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       c.legal_name, c.company_rut, c.type, c.quantity, c.value_clp,
       c.is_controlling, c.business_activity
FROM declaration d
JOIN person p ON p.person_id = d.person_id
JOIN company c ON c.declaration_id = d.declaration_id
WHERE p.full_name = 'MIGUEL ALEJANDRO LARA VALDEBENITO'
  AND d.source_id = '1227185';

-- Contrasta la identidad de proveedor atada al cuerpo RUT de la declaración.
SELECT supplier_rut, supplier_dv, dv_matches, name, activity,
       n_orders, first_order_date, last_order_date, amount_clp
FROM supplier
WHERE supplier_rut = '80276200';

-- Órdenes atribuidas por la llave RUT, deduplicadas con is_primary_for_person.
SELECT count(*) AS unique_orders,
       round(sum(amount_clp), 0) AS amount_clp,
       round(sum(amount_uf), 2) AS amount_uf,
       min(sent_date) AS first_date,
       max(sent_date) AS last_date,
       count(DISTINCT buyer_name) AS buyers,
       count(*) FILTER (WHERE same_institution IS TRUE) AS same_yes,
       count(*) FILTER (WHERE same_institution IS FALSE) AS same_no,
       count(*) FILTER (WHERE same_institution IS NULL) AS same_unknown
FROM declared_supply_order
WHERE person_id = (SELECT person_id FROM person
                   WHERE full_name = 'MIGUEL ALEJANDRO LARA VALDEBENITO')
  AND supplier_rut = '80276200'
  AND is_primary_for_person;

SELECT order_code, sent_date, status, buyer_name, supplier_rut,
       legal_name, amount_clp, amount_uf, timing, same_institution, url
FROM declared_supply_order
WHERE person_id = (SELECT person_id FROM person
                   WHERE full_name = 'MIGUEL ALEJANDRO LARA VALDEBENITO')
  AND supplier_rut = '80276200'
  AND is_primary_for_person
ORDER BY sent_date, order_code;
