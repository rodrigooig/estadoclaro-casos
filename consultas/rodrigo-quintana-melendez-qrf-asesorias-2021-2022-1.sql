-- Corte oro 2026-12-03T02:20:48+00:00. Importante: las OC primarias están en UF; no asumir que conversiones del oro son montos originales.
SELECT p.full_name,d.legal_name,d.supplier_rut,d.supplier_dv,d.n_orders_during,d.n_buyers,d.n_direct_award,round(d.amount_clp_during) monto
FROM declared_supply d JOIN person p USING(person_id)
WHERE d.is_controlling AND NOT d.is_widely_held AND d.n_buyers >= 2 AND d.n_orders_during >= 3 AND d.amount_clp_during > 40000000
ORDER BY d.amount_clp_during DESC LIMIT 70;

SELECT DISTINCT order_code,sent_date,status,route,buyer_name,amount_clp,amount_uf,tender_code,url
FROM declared_supply_order
WHERE person_id='91d79ee873848013fe66465d3cddf3d0' AND supplier_rut='76941855' AND timing='during'
ORDER BY sent_date;

SELECT DISTINCT d.declaration_date,d.source_id,d.declaration_id
FROM declaration d JOIN declared_supply_order s USING(declaration_id)
WHERE s.person_id='91d79ee873848013fe66465d3cddf3d0' AND s.supplier_rut='76941855'
ORDER BY d.declaration_date;
