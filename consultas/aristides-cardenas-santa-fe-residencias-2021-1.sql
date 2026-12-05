-- Oro: meta.build_date 2026-12-04T19:31:03+00:00. Una fila por orden vinculada a declaración.
SELECT o.order_code, o.url, o.sent_date, o.status, o.route, o.buyer_name,
       o.amount_clp, round(o.amount_uf, 2) AS amount_uf, o.same_institution,
       d.source_id, d.declaration_date, d.position, d.institution
FROM declared_supply_order o
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
WHERE p.full_name = 'ARISTIDES OSVALDO CARDENAS GARCIA'
  AND o.supplier_rut = '76192014' AND o.timing = 'during'
  AND o.exclusion_reason IS NULL
ORDER BY o.sent_date;
-- Contrastar buyer_name con ficha de cada OC: una denominación difiere.
