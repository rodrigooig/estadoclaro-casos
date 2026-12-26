-- Oro meta.build_date 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
-- Orden narrable: una fila primaria por persona y código; no sumar estados de pago como contratos.
SELECT p.full_name, d.source_id, d.declaration_date, d.start_date, d.position, d.institution,
       o.supplier_rut, o.legal_name, o.order_code, o.url, o.sent_date, o.status,
       o.route, o.buyer_name, o.amount_clp, o.amount_uf, o.timing, o.same_institution
FROM declared_supply_order o JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name = 'JUAN SEGUNDO NECULHUAL TROPA' AND o.is_primary_for_person
  AND o.timing = 'during' AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
