-- Corte del oro: 2026-11-27T21:06:24+00:00
-- Reproduce las tres líneas de Servel del candidato y el cruce RUT exacto con
-- la sociedad declarada. No se interpreta la solicitud como pago efectuado.
SELECT
  p.full_name,
  d.source_id AS declaration_source_id,
  d.declaration_date,
  d.declaration_type,
  d.institution,
  d.position,
  co.legal_name,
  co.company_rut AS company_rut_body,
  co.type AS declared_type,
  co.quantity AS declared_quantity_or_percentage,
  co.business_activity,
  s.line_id,
  s.amount_clp,
  s.amount_uf,
  s.is_rejected,
  s.reimbursement_type,
  s.description,
  e.document_date,
  e.document_number,
  e.account_label,
  e.reimbursement_requested,
  c.audit_status,
  c.source_uri
FROM campaign_self_supply s
JOIN campaign c USING (campaign_id)
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = s.person_id
JOIN company co ON co.declaration_id = s.declaration_id AND co.asset_id = s.asset_id
JOIN campaign_expense e ON e.campaign_id = s.campaign_id AND e.line_id = s.line_id
WHERE s.person_id = '3fe1e05b13f7be472bb00f4fe6fef886'
  AND c.election_year = 2024
ORDER BY s.line_id;
