-- Oro: meta.build_date 2026-12-07T17:41:42+00:00. Una fila por código.
SELECT DISTINCT o.order_code, o.sent_date, o.buyer_name, o.status, o.route,
       o.amount_clp, o.amount_uf, o.url, o.same_institution
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'JULIO ALEJANDRO CANO SAN MARTIN'
  AND o.supplier_rut = '76394638' AND o.timing = 'during'
ORDER BY o.sent_date;
