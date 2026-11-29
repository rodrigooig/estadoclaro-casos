-- Órdenes deduplicadas por declared_supply_order: RUT societario y persona.
SELECT order_code, url, sent_date, status, route, is_direct_award, is_agile,
       buyer_name, amount_clp, amount_uf, main_rubro, timing,
       same_institution, exclusion_reason
FROM declared_supply_order
WHERE person_id = (
    SELECT person_id FROM declarant
    WHERE full_name = 'NASLO ALBERTO BRAVO PÉREZ'
)
  AND supplier_rut = '76958669'
ORDER BY sent_date, order_code;
