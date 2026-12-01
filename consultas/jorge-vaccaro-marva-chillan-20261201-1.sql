-- Seed and unique procurement evidence; read-only on gold.
SELECT supplier_rut, supplier_name, order_code, sent_date, status, buyer_name, amount_clp, amount_uf, route, main_rubro
FROM purchase_order
WHERE supplier_rut = '78442800'
  AND buyer_name = 'I MUNICIPALIDAD DE CHILLAN'
  AND sent_date >= DATE '2021-01-01'
ORDER BY sent_date;

SELECT supplier_rut, supplier_name, COUNT(DISTINCT order_code) AS orders,
       SUM(amount_clp) AS clp, SUM(amount_uf) AS uf
FROM purchase_order
WHERE supplier_rut = '78442800'
  AND buyer_name = 'I MUNICIPALIDAD DE CHILLAN'
  AND sent_date >= DATE '2026-01-01'
GROUP BY 1,2;

SELECT ca.election_year, ca.office, ca.name, ca.audit_status, ca.outcome,
       ca.source_uri, ca.self_supply_clp, ca.self_supply_rejected_clp
FROM campaign ca JOIN person p USING (person_id)
WHERE p.full_name = 'JORGE EDUARDO VACCARO COLLAO';
