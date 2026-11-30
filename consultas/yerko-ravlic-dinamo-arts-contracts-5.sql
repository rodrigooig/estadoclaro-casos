-- Corte del oro: 2026-11-27T21:06:24+00:00. Solo ejecutar con ec-gold-sql.
-- DIP primaria (InfoProbidad ID 1713872) cruzada por RUT exacto y fecha declarada.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       c.legal_name, c.company_rut, c.type, c.quantity, c.value_clp, c.is_controlling
FROM declaration d
JOIN person p ON p.person_id = d.person_id
JOIN company c ON c.declaration_id = d.declaration_id
WHERE d.source_id = '1713872'
  AND p.full_name = 'YERKO NAJIB RAVLIC ELAL'
  AND c.company_rut = '76195295';

-- Única orden de compra durante las ventanas de las declaraciones actuales, según el oro;
-- las demás compras no se atribuyen a esa ventana como "during".
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name, o.amount_clp,
       o.amount_uf, o.timing, o.same_institution
FROM declared_supply_order o
WHERE o.supplier_rut = '76195295'
ORDER BY o.sent_date, o.order_code;