-- Oro meta.build_date: 2026-12-12T02:23:16+00:00. RUT sin DV según modelo.
-- Órdenes de la sociedad desde la adquisición informada en la DIP; no acredita
-- retroactivamente que la propiedad se mantuvo sin interrupción.
SELECT order_code, sent_date, status, buyer_name, amount_clp, amount_uf, route, url
FROM purchase_order
WHERE supplier_rut = '77022361' AND sent_date >= DATE '2025-05-02'
  AND exclusion_reason IS NULL
ORDER BY sent_date;
SELECT buyer_name, count(*) n, sum(amount_clp) total_clp, round(sum(amount_uf),2) uf
FROM purchase_order
WHERE supplier_rut = '77022361' AND sent_date >= DATE '2025-05-02'
  AND exclusion_reason IS NULL
GROUP BY buyer_name;
SELECT declaration_id, declaration_date, source_id, institution, position
FROM declaration WHERE person_id = '7d5e1ad660f217c233fec10fa87290e0'
ORDER BY declaration_date DESC;
SELECT * FROM declared_supply_order
WHERE person_id = '7d5e1ad660f217c233fec10fa87290e0' AND is_primary_for_person
ORDER BY sent_date;
