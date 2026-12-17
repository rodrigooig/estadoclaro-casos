-- Oro de solo lectura, meta.build_date 2026-12-16T04:17:27+00:00.
-- Ventanas acreditadas por declaración, órdenes únicas primarias por persona.
SELECT o.order_code, o.sent_date, o.buyer_name, o.amount_clp, o.amount_uf,
       o.route, o.status, o.url, d.source_id, d.declaration_date,
       d.position, d.institution, o.same_institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'RAÚL RAMÓN CASTRO LETELIER'
  AND o.supplier_rut = '96606180'
  AND o.timing = 'during' AND o.is_primary_for_person
ORDER BY o.sent_date, o.order_code;
