-- Oro: corte meta.build_date 2026-12-18T15:44:50+00:00. Ejecutar con ec-gold-sql.
-- Órdenes únicas del RUT declarado, incluido el historial anterior a las DIP.
SELECT order_code, sent_date, status, buyer_name, route, amount_clp, amount_uf, supplier_dv
FROM purchase_order WHERE supplier_rut = '76101158' ORDER BY sent_date;

-- Identidad, DIP, sociedad y cruce temporal: una misma OC puede repetirse por DIP.
SELECT d.source_id, d.declaration_date, d.position, d.institution, d.start_date,
       c.legal_name, c.company_rut, c.quantity, c.type, c.is_controlling,
       o.order_code, o.timing, o.same_institution, o.is_primary_for_person
FROM declaration d JOIN company c USING (declaration_id)
LEFT JOIN declared_supply_order o ON o.declaration_id=d.declaration_id AND o.asset_id=c.asset_id
WHERE d.person_id='56567ad320bb9ce10769bf1dacdbee52' AND c.company_rut='76101158'
ORDER BY d.declaration_date;

SELECT date, value FROM uf_series WHERE date=DATE '2019-01-29';
