-- Verificación primaria posterior a la ficha previa: gasto Servel, declaración y compras por RUT.
SELECT p.full_name, c.campaign_id, c.election_year, c.office, c.region, c.territory,
       c.audit_status, c.source_uri AS servel_uri,
       cs.line_id, cs.legal_name, cs.amount_clp, cs.amount_uf, cs.is_rejected,
       cs.reimbursement_type, cs.description, cs.declaration_id, cs.asset_id,
       d.declaration_date, d.position, d.institution, d.source_id AS infoprobidad_id,
       co.company_rut, co.business_activity, co.quantity, co.is_controlling
FROM campaign_self_supply cs
JOIN campaign c USING (campaign_id)
JOIN person p ON p.person_id = cs.person_id
LEFT JOIN declaration d ON d.declaration_id = cs.declaration_id
LEFT JOIN company co ON co.declaration_id = cs.declaration_id AND co.asset_id = cs.asset_id
WHERE p.full_name = 'MARCOS JOSE GATICA EMPARANZA';

SELECT supplier_rut, supplier_name, count(DISTINCT order_code) AS n_orders,
       sum(amount_clp) AS total_clp, min(sent_date) AS first_date, max(sent_date) AS last_date
FROM purchase_order
WHERE supplier_rut = '79795080'
GROUP BY supplier_rut, supplier_name
ORDER BY first_date;
