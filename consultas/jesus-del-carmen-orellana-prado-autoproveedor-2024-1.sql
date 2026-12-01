-- Oro: meta.build_date = 2026-11-27T21:06:24+00:00
-- Consultar solo con ec-gold-sql; no usar la API pública.
SELECT
  p.full_name,
  c.election_year,
  c.audit_status,
  c.expense_clp,
  c.rejected_expense_clp,
  c.fiscal_reimbursement_clp,
  css.line_id,
  css.amount_clp,
  css.amount_uf,
  css.is_rejected,
  css.reimbursement_type,
  css.description,
  d.source_id,
  d.declaration_date,
  d.position,
  d.institution,
  co.company_rut,
  co.legal_name,
  co.type,
  co.quantity,
  co.value_clp,
  co.is_controlling
FROM campaign_self_supply css
JOIN campaign c USING (campaign_id)
JOIN person p ON p.person_id = css.person_id
LEFT JOIN declaration d ON d.declaration_id = css.declaration_id
LEFT JOIN company co ON co.declaration_id = d.declaration_id AND co.asset_id = css.asset_id
WHERE p.full_name ILIKE '%ORELLANA%PRADO%';
