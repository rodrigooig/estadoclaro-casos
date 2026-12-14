-- Corte gold 2026-12-12T02:23:16+00:00; ejecutar ec-gold-sql.
SELECT s.sent_date,s.order_code,s.amount_clp,s.amount_uf,s.buyer_name,s.status,s.route,s.url,d.source_id,d.institution,d.position
FROM declared_supply_order s JOIN person p USING(person_id) JOIN declaration d USING(declaration_id)
WHERE p.full_name='FELIPE IZQUIERDO PARGA' AND s.supplier_rut='91770000'
  AND s.timing='during' AND s.is_primary_for_person AND s.exclusion_reason IS NULL
ORDER BY s.sent_date;
