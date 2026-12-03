-- Corte gold: 2026-12-03T01:12:08+00:00. Ejecutar con ec-gold-sql.
SELECT * FROM office WHERE person_id = 'e3d676d24121e729a319c7ca5eac41fb';
SELECT d.declaration_date, d.source_id, c.legal_name, c.company_rut, c.quantity, c.is_controlling, c.acquisition_date FROM declaration d JOIN company c USING (declaration_id) WHERE d.person_id = 'e3d676d24121e729a319c7ca5eac41fb' AND c.company_rut = '78661470';
SELECT * FROM declaration_window WHERE person_id = 'e3d676d24121e729a319c7ca5eac41fb';
SELECT order_code, sent_date, status, buyer_name, amount_clp, amount_uf, tender_code FROM purchase_order WHERE supplier_rut = '78661470' AND buyer_name ILIKE '%PODER JUDICIAL%' ORDER BY sent_date DESC;
SELECT order_code, sent_date, timing, same_institution, amount_clp, amount_uf FROM declared_supply_order WHERE person_id = 'e3d676d24121e729a319c7ca5eac41fb' AND is_primary_for_person ORDER BY sent_date DESC;
