-- ec-gold-sql; corte meta.build_date 2026-12-18T15:44:50+00:00.
-- Órdenes históricas de la proveedora; no atribuirlas todas a la persona ni sumar como pagos.
SELECT order_code, sent_date, status, amount_clp, amount_uf, buyer_name, route
FROM purchase_order WHERE supplier_rut='76163447' ORDER BY sent_date DESC;
-- Órdenes ligadas al periodo de declaración; periodo es inferencia del modelo.
SELECT d.declaration_date,d.source_id,d.position,d.institution,o.order_code,o.sent_date,
       o.status,o.route,o.amount_clp,o.amount_uf,o.buyer_name,o.same_institution,o.legal_name,o.supplier_rut
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name='SCARLETT ANA MUÑOZ VENEGAS' AND o.timing='during' AND o.exclusion_reason IS NULL;
