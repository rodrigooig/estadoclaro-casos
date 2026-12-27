-- Oro meta.build_date 2026-12-25T16:26:28+00:00; una fila por OC primaria de la persona.
SELECT order_code, sent_date, status, route, buyer_name, supplier_rut,
       amount_clp, amount_uf, timing, same_institution, url
FROM declared_supply_order
WHERE person_id = 'd874d21578a7133849651ee479450558'
  AND is_primary_for_person AND same_institution = true
ORDER BY sent_date;
