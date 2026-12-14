-- Oro meta.build_date 2026-12-12T02:23:16+00:00. Una fila por OC.
SELECT order_code, sent_date, amount_clp, amount_uf, status, route,
       tender_code, buyer_name, supplier_rut, supplier_dv, url
FROM purchase_order
WHERE supplier_rut = '77666798'
ORDER BY sent_date;

-- Declaraciones y sociedades: la rectificación y la posterior son fotos distintas.
SELECT d.source_id, d.declaration_date, d.declaration_type, d.position,
       d.institution, c.legal_name, c.company_rut, c.quantity, c.is_controlling
FROM declaration d JOIN person p USING(person_id)
LEFT JOIN company c USING(declaration_id)
WHERE p.full_name = 'CESAR EUGENIO MENA RETAMAL'
  AND d.source_id IN ('1806567','1811755','1760333')
ORDER BY d.declaration_date;
