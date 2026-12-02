-- Relación comprobada por campaign_id + declaración/persona + RUT societario exacto.
-- Montos del gasto desde Servel; UF reportada por el oro en la fecha del gasto.
SELECT
  c.campaign_id,
  c.name AS candidate,
  c.election_key,
  c.source_uri AS servel_report,
  c.audit_status,
  c.expense_clp AS campaign_expense_clp,
  c.rejected_expense_clp AS campaign_rejected_clp,
  c.reimbursement_requested_clp AS campaign_reimbursement_requested_clp,
  c.fiscal_reimbursement_clp AS campaign_fiscal_reimbursement_clp,
  d.source_id AS declaration_source_id,
  d.declaration_date,
  d.position,
  d.institution,
  co.company_rut,
  co.legal_name,
  co.type AS declared_participation_type,
  co.quantity AS declared_quantity,
  co.is_controlling AS declared_control,
  ce.line_id,
  ce.document_date,
  ce.document_number,
  ce.supplier_name,
  ce.amount_clp,
  ce.amount_uf,
  ce.account_label,
  ce.is_rejected,
  ce.reimbursement_type,
  (SELECT value FROM meta WHERE key = 'build_date') AS gold_build_date
FROM campaign_self_supply css
JOIN campaign c USING (campaign_id)
JOIN declaration d ON d.declaration_id = css.declaration_id
JOIN campaign_expense ce USING (line_id)
JOIN company co
  ON co.declaration_id = css.declaration_id
 AND co.asset_id = css.asset_id
WHERE c.campaign_id = 'c35cffa78b6947908c1709ad7d7fd0ef'
  AND co.company_rut = '76028531'
ORDER BY ce.amount_clp DESC;
