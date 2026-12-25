-- Oro corte 2026-12-22T16:39:21+00:00; evita duplicados por declaración.
SELECT declaration_id, order_code, sent_date, status, route, buyer_name, supplier_rut, amount_clp, amount_uf, timing, same_institution, url
FROM declared_supply_order
WHERE person_id='2cc40e1579251d78e2d97b951d79afcb' AND is_primary_for_person
ORDER BY sent_date;
