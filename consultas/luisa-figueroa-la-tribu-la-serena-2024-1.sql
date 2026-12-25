-- Corte del oro: 2026-12-22T16:39:21+00:00. Filas de OC deduplicadas por persona.
SELECT declaration_id, supplier_rut, legal_name, is_controlling, order_code, sent_date,
       status, route, buyer_name, amount_clp, amount_uf, timing, same_institution
FROM declared_supply_order
WHERE person_id = '9900704998f6811564701b77d5933ca6' AND is_primary_for_person
ORDER BY sent_date;
