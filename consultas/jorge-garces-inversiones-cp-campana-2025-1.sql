-- EstadoClaro gold, corte 2026-11-27T21:06:24+00:00. Reproduce la DIP y el gasto Servel asociado por person_id.
WITH target AS (
  SELECT person_id
  FROM declaration
  WHERE source_id = '1505491'
),
company_declared AS (
  SELECT d.source_id, d.declaration_date, p.full_name, d.position, d.institution,
         c.legal_name, c.company_rut, c.quantity, c.is_controlling, c.value_clp
  FROM declaration d
  JOIN target t USING (person_id)
  JOIN person p USING (person_id)
  JOIN company c USING (declaration_id)
  WHERE c.company_rut = '76214007'
),
campaign_lines AS (
  SELECT c.name, c.office, c.region, c.territory, c.election_year,
         c.audit_status, c.outcome, c.expense_clp, c.rejected_expense_clp,
         c.reimbursement_requested_clp,
         s.legal_name, s.amount_clp, s.amount_uf, s.is_rejected,
         s.reimbursement_type, s.description, s.line_id
  FROM campaign_self_supply s
  JOIN campaign c USING (campaign_id)
  JOIN target t ON t.person_id = s.person_id
)
SELECT 'declaration' AS section, CAST(source_id AS VARCHAR) AS source_or_line,
       CAST(declaration_date AS VARCHAR) AS date, full_name AS identity,
       legal_name AS society, company_rut AS rut, quantity AS declared_quantity,
       is_controlling AS declared_controller, value_clp AS declared_value_clp,
       NULL AS amount_clp, NULL AS amount_uf, NULL AS rejected, NULL AS audit_status,
       NULL AS description
FROM company_declared
UNION ALL
SELECT 'campaign' AS section, CAST(line_id AS VARCHAR) AS source_or_line,
       CAST(election_year AS VARCHAR) AS date, name AS identity,
       legal_name AS society, NULL AS rut, NULL AS declared_quantity,
       NULL AS declared_controller, NULL AS declared_value_clp,
       amount_clp, amount_uf, is_rejected, audit_status, description
FROM campaign_lines
ORDER BY section, source_or_line;

-- Totales de las líneas positivas del mismo proveedor; el registro de $0 es una línea de duplicado.
WITH target AS (SELECT person_id FROM declaration WHERE source_id = '1505491')
SELECT c.name, c.audit_status, c.outcome,
       COUNT(*) FILTER (WHERE s.amount_clp > 0) AS positive_lines,
       SUM(s.amount_clp) FILTER (WHERE s.amount_clp > 0) AS amount_clp,
       SUM(s.amount_uf) FILTER (WHERE s.amount_clp > 0) AS amount_uf,
       COUNT(*) FILTER (WHERE s.amount_clp > 0 AND s.is_rejected) AS rejected_lines,
       SUM(s.amount_clp) FILTER (WHERE s.amount_clp > 0 AND s.is_rejected) AS rejected_clp,
       c.expense_clp AS campaign_expenses_clp,
       c.rejected_expense_clp AS all_rejected_expenses_clp,
       c.reimbursement_requested_clp
FROM campaign_self_supply s
JOIN campaign c USING (campaign_id)
JOIN target t ON t.person_id = s.person_id
GROUP BY ALL;
