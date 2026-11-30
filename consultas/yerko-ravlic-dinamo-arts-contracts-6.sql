-- Corte del oro: 2026-11-27T21:06:24+00:00. Servel (Reporte_Ingresos_Gastos_Definitivas2024.xlsx) representado en campaign / campaign_expense.
-- Solo identidad de candidatura por person_id; comprueba auditoría y gasto declarado a la sociedad.
SELECT ca.name, ca.office, ca.region, ca.election_year, ca.audit_status,
       ca.expense_clp, ca.expense_uf, ca.n_self_supply, ca.self_supply_clp,
       ca.source_uri
FROM campaign ca
WHERE ca.person_id = (
  SELECT person_id FROM person
  WHERE full_name = 'YERKO NAJIB RAVLIC ELAL'
);

SELECT ce.document_date, ce.supplier_name, ce.supplier_rut, ce.amount_clp,
       ce.account_label, ce.is_rejected, ce.reimbursement_type
FROM campaign_expense ce
JOIN campaign ca ON ca.campaign_id = ce.campaign_id
WHERE ca.person_id = (
  SELECT person_id FROM person
  WHERE full_name = 'YERKO NAJIB RAVLIC ELAL'
)
ORDER BY ce.document_date, ce.amount_clp DESC;