-- Query: Servel campaign audit row and any expense ledger entries for Essio Guidotti.
-- Gold read-only; cross-check the primary 2024 Servel workbook separately.
SELECT c.election_year, c.office, c.region, c.territory, c.name,
       c.audit_status, c.outcome, c.expense_clp, c.rejected_expense_clp,
       c.source_uri, count(e.line_id) AS expense_rows,
       sum(e.amount_clp) AS ledger_total_clp,
       sum(CASE WHEN e.is_rejected THEN e.amount_clp ELSE 0 END) AS rejected_lines_clp
FROM campaign c
LEFT JOIN campaign_expense e USING (campaign_id)
WHERE lower(c.name) LIKE '%essio%guidotti%'
GROUP BY ALL;
