-- Oro de solo lectura, meta.build_date 2026-12-16T04:17:27+00:00.
-- Una fila por orden y declaración; no sumar sin deduplicar si cambia el filtro.
SELECT d.source_id,d.declaration_date,d.start_date,d.position,d.institution,
 o.sent_date,o.order_code,o.legal_name,o.supplier_rut,o.amount_clp,o.amount_uf,
 o.buyer_name,o.route,o.status,o.same_institution,o.url
FROM declared_supply_order o JOIN declaration d USING(declaration_id)
WHERE o.person_id='1d235fc18fa02bfcebe538b370d9a82d'
 AND o.supplier_rut='77560166' AND o.timing='during'
ORDER BY o.sent_date;
