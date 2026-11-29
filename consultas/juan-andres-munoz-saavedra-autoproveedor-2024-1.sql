-- Corte del oro: 2026-11-27T21:06:24+00:00
-- Semilla: campañas 2024 con gasto de proveedor identificado por RUT que coincide
-- con una sociedad declarada; prioriza montos materiales para revisión primaria.
SELECT
  p.full_name,
  c.election_year,
  c.office,
  c.region,
  c.territory,
  s.legal_name,
  COUNT(*) AS n_lines,
  SUM(s.amount_clp) AS amount_clp,
  SUM(s.amount_uf) AS amount_uf,
  SUM(CASE WHEN s.reimbursement_type IS NOT NULL THEN s.amount_clp ELSE 0 END) AS reimbursement_requested_clp,
  SUM(CASE WHEN s.is_rejected THEN s.amount_clp ELSE 0 END) AS rejected_clp,
  c.audit_status,
  c.source_uri
FROM campaign_self_supply s
JOIN campaign c USING (campaign_id)
JOIN person p ON p.person_id = s.person_id
WHERE c.election_year = 2024
GROUP BY ALL
ORDER BY amount_clp DESC;
