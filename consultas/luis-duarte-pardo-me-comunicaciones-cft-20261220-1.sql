-- Corte oro: 2026-12-18T15:44:50+00:00. Una ventana enlaza una foto, no prueba tenencia continua.
SELECT p.full_name, o.declaration_id, o.legal_name, o.supplier_rut,
       o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.status, o.route, o.tender_code, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'LUIS ALBERTO DUARTE PARDO'
ORDER BY o.sent_date;
