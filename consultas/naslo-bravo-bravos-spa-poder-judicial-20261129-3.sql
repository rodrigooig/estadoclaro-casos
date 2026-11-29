-- Presencia de campaña Servel asociada al person_id del declarante en el oro.
SELECT election_year, office, audit_status, outcome, expense_clp,
       rejected_expense_clp, self_supply_clp, source_uri
FROM campaign
WHERE person_id = (
    SELECT person_id FROM declarant
    WHERE full_name = 'NASLO ALBERTO BRAVO PÉREZ'
)
ORDER BY election_year DESC;
