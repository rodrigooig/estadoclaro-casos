-- ec-gold-sql; corte 2026-12-12T02:23:16+00:00. Una fila por orden y declaración vinculada.
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
 c.legal_name, c.company_rut, c.quantity, c.is_controlling,
 x.order_code, x.sent_date, x.buyer_name, x.status, x.route,
 x.amount_clp, x.amount_uf, x.same_institution, x.url
FROM declared_supply_order x JOIN person p USING(person_id)
JOIN declaration d USING(declaration_id)
JOIN company c ON c.declaration_id=x.declaration_id AND c.asset_id=x.asset_id
WHERE p.full_name='GUILLERMO RODRIGUEZ GONZALEZ'
 AND x.supplier_rut='76087496' AND x.timing='during'
 AND x.is_primary_for_person AND x.exclusion_reason IS NULL
ORDER BY x.sent_date;
