-- Oro, corte meta.build_date 2026-12-16T04:17:27+00:00. Ejecutar con ec-gold-sql.
-- OC registradas en el oro para el RUT, sin sumar filas por declaración.
SELECT order_code, sent_date, buyer_name, status, route, declared_amount,
       currency, amount_clp, amount_uf, url
FROM purchase_order WHERE supplier_rut = '76084155' ORDER BY sent_date;

-- Cruce de la pantalla y foto de declaración utilizada.
SELECT p.full_name, o.order_code, o.legal_name, o.supplier_rut, o.amount_uf,
       o.same_institution, o.timing, d.declaration_date, d.source_id,
       d.institution, d.position
FROM declared_supply_order o JOIN declarant p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name ILIKE '%OSSAND%IRARR%' AND o.supplier_rut = '76084155';
