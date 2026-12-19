-- Corte gold: 2026-12-18T15:44:50+00:00. Lectura mediante ec-gold-sql.
SELECT name, office, territory, audit_status, outcome, expense_clp,
       rejected_expense_clp, rejected_expense_uf, source_uri
FROM campaign WHERE name = 'CRISTIAN TAPIA RAMOS';
