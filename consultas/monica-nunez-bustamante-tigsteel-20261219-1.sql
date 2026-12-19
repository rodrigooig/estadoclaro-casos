-- ec-gold-sql; oro meta.build_date 2026-12-18T15:44:50+00:00
-- Detalle de órdenes de la persona, sin sumar vínculos duplicados.
SELECT DISTINCT d.source_id,d.declaration_date,d.start_date,d.institution,d.position,
       o.legal_name,o.supplier_rut,o.order_code,o.sent_date,o.status,o.route,
       o.amount_clp,o.amount_uf,o.buyer_name,o.same_institution,o.url
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
WHERE p.full_name='MONICA ISABEL NUÑEZ BUSTAMANTE'
  AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;

-- Contraste de todas las órdenes disponibles del mismo RUT, sin ventana declarativa.
SELECT sent_date,order_code,status,buyer_name,amount_clp,amount_uf,url,route
FROM purchase_order WHERE supplier_rut='78801070' ORDER BY sent_date;

-- Serie declarada, manteniendo la unidad ambigua de quantity.
SELECT d.source_id,d.declaration_date,d.position,d.institution,c.legal_name,
       c.quantity,c.is_controlling,c.company_rut
FROM declaration d JOIN person p USING(person_id) JOIN company c USING(declaration_id)
WHERE p.full_name='MONICA ISABEL NUÑEZ BUSTAMANTE' AND c.company_rut='78801070'
ORDER BY d.declaration_date;
