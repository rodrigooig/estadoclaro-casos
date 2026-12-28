-- Oro de EstadoClaro, meta.build_date 2026-12-25T16:26:28+00:00.
-- Una fila por orden primaria del cruce, no implica cargo vigente.
SELECT p.full_name, o.order_code, o.sent_date, o.status, o.buyer_name,
       o.amount_clp, o.amount_uf, o.timing, o.same_institution, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'JUAN ENRIQUE CASTRO PRIETO'
  AND o.supplier_rut = '78507380' AND o.is_primary_for_person
ORDER BY o.sent_date;
