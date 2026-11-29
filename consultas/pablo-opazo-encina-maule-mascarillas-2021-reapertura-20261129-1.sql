-- Contraste primario DIP × orden, por RUT; un registro por orden.
-- Oro de solo lectura; corte en meta.build_date.
WITH dip AS (
    SELECT d.person_id, d.source_id, d.declaration_date, d.position, d.institution,
           d.declaration_type, c.legal_name AS declared_name,
           c.company_rut, c.quantity, c.value_clp, c.type, c.is_controlling
    FROM declaration d
    JOIN company c ON c.declaration_id = d.declaration_id
    WHERE d.source_id = '592981'
      AND c.company_rut = '76694754'
), orders AS (
    SELECT DISTINCT order_code, sent_date, status, route, tender_code,
           supplier_name, supplier_rut, buyer_name, amount_clp, amount_uf,
           url, main_rubro
    FROM purchase_order
    WHERE supplier_rut = '76694754'
      AND order_code = '4690-177-SE21'
)
SELECT (SELECT value FROM meta WHERE key = 'build_date') AS gold_cut,
       dip.source_id, dip.declaration_date, dip.position, dip.institution,
       dip.declaration_type, dip.declared_name, dip.company_rut,
       dip.quantity, dip.value_clp, dip.type, dip.is_controlling,
       orders.order_code, orders.sent_date, orders.status, orders.route,
       orders.tender_code, orders.supplier_name, orders.supplier_rut,
       orders.buyer_name, orders.amount_clp, orders.amount_uf,
       orders.main_rubro, orders.url
FROM dip
LEFT JOIN orders ON orders.supplier_rut = dip.company_rut;
