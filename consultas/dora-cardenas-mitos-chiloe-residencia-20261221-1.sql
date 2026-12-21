-- Oro de corte 2026-12-18T15:44:50+00:00; una fila por persona y código.
WITH ordenes AS (
 SELECT o.*, row_number() OVER (PARTITION BY o.person_id,o.order_code ORDER BY o.sent_date,o.declaration_id) AS rn
 FROM declared_supply_order o
 WHERE o.timing='during' AND o.exclusion_reason IS NULL
)
SELECT p.full_name,d.source_id,d.declaration_date,d.institution,d.position,
 o.supplier_rut,o.legal_name,o.order_code,o.buyer_name,o.sent_date,
 o.amount_clp,o.amount_uf,o.route,o.status,o.same_institution,o.url
FROM ordenes o JOIN person p ON p.person_id=o.person_id
JOIN declaration d ON d.declaration_id=o.declaration_id
WHERE p.full_name='DORA ALEJANDRA CARDENAS MANQUEMILLA' AND o.rn=1
ORDER BY o.sent_date;
