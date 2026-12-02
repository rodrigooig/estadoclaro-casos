-- Total de líneas identificadas para la candidatura y para el RUT de sociedad declarada.
SELECT
  COUNT(*) AS line_count,
  SUM(ce.amount_clp) AS self_supply_clp,
  SUM(ce.amount_uf) AS self_supply_uf,
  SUM(CASE WHEN ce.reimbursement_type = 'Reembolso directo al candidato'
           THEN ce.amount_clp ELSE 0 END) AS direct_reimbursement_lines_clp,
  SUM(CASE WHEN ce.is_rejected THEN ce.amount_clp ELSE 0 END) AS rejected_lines_clp
FROM campaign_self_supply css
JOIN campaign_expense ce USING (line_id)
WHERE ce.campaign_id = 'c35cffa78b6947908c1709ad7d7fd0ef';
