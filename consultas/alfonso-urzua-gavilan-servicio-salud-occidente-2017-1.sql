-- Semilla y orden primaria de Alfonso Iván Urzúa Gavilán / Alfonso Urzúa y Cía. Ltda.
SELECT p.full_name, d.source_id, d.declaration_id, d.declaration_date, d.position, d.institution,
       c.company_rut, c.legal_name, c.type, c.quantity, c.is_controlling,
       dso.order_code, dso.url, dso.sent_date, dso.status, dso.amount_clp, dso.amount_uf,
       dso.buyer_name, dso.route, dso.tender_code, dso.exclusion_reason, dso.timing,
       dso.same_institution, dso.name_similarity
FROM declared_supply_order dso
JOIN declaration d ON d.declaration_id = dso.declaration_id
JOIN person p ON p.person_id = dso.person_id
JOIN company c ON c.declaration_id = d.declaration_id
               AND c.company_rut = dso.supplier_rut
WHERE p.full_name = 'ALFONSO IVÁN URZÚA GAVILÁN'
ORDER BY dso.sent_date;
