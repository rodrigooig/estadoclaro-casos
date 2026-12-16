-- Corte del oro: 2026-12-16T04:17:27+00:00. Una fila por código.
SELECT DISTINCT p.full_name, d.source_id, d.declaration_date, d.position,
 d.institution, o.legal_name, o.supplier_rut, o.order_code, o.sent_date,
 o.buyer_name, o.amount_clp, o.amount_uf, o.status, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'CLAUDIA ANDREA HERRERA VERGARA'
 AND o.supplier_rut = '76365479' AND o.timing = 'during'
 AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;

-- Comprobación acotada de posibles compradores del Ministerio Público.
SELECT buyer_name, count(*) AS n
FROM purchase_order WHERE supplier_rut='76365479' AND exclusion_reason IS NULL
 AND (upper(buyer_name) LIKE '%FISCAL%' OR upper(buyer_name) LIKE '%MINISTERIO PUBLICO%')
GROUP BY buyer_name;

-- Total de las dos órdenes cotejadas, una fila por OC.
SELECT count(*) AS n, sum(amount_clp) AS pesos, round(sum(amount_uf),2) AS uf
FROM purchase_order WHERE order_code IN ('545598-272-SE24','1306450-46-SE24');
