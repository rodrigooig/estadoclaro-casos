-- Oro corte 2026-12-29T17:06:12+00:00; ec-gold-sql consultas/pablo-urrutia-quilaco-calefaccion-puerto-varas-20261229-1.sql
-- Solo una fila primaria por orden/persona; montos históricos no deflactados.
SELECT d.source_id, d.declaration_date, d.position, d.institution,
       o.order_code, o.sent_date, o.status, o.buyer_name, o.supplier_rut,
       o.legal_name, o.amount_clp, o.amount_uf, o.route, o.same_institution, o.url
FROM declared_supply_order o JOIN declaration d USING (declaration_id)
WHERE o.person_id = '9a88cb841a9cd3a36dbfe0d7950fa1bc'
  AND o.timing = 'during' AND o.is_primary_for_person
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
