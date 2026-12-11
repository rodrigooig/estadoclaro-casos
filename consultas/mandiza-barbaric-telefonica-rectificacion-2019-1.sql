-- ec-gold-sql, corte meta.build_date 2026-12-08T21:18:57+00:00.
-- La DIP incluye aclaración textual que niega participación. Esto solo identifica señales.
SELECT count(DISTINCT o.order_code) AS ordenes,
       min(o.sent_date) AS primera, max(o.sent_date) AS ultima
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='MANDIZA ROSA BARBARIC SCIARAFFIA'
  AND o.supplier_rut='90635000' AND o.timing='during'
  AND o.exclusion_reason IS NULL AND o.is_primary_for_person;

SELECT o.order_code,o.sent_date,o.buyer_name,o.status,o.route,
       o.amount_clp,o.amount_uf,o.url,d.source_id,po.currency
FROM declared_supply_order o JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
JOIN purchase_order po USING(order_code)
WHERE p.full_name='MANDIZA ROSA BARBARIC SCIARAFFIA'
  AND o.supplier_rut='90635000' AND o.timing='during'
  AND o.exclusion_reason IS NULL AND o.is_primary_for_person
  AND o.order_code IN ('1725-3036-SE19','2345-889-SE19');
