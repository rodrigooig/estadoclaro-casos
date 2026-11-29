-- Comprobación de cuentas de Servel enlazadas a la persona en el artefacto.
-- Un resultado vacío no descarta cuentas fuera de las elecciones cargadas.
SELECT election_year, election_name, name, office, audit_status, outcome, source_uri
FROM campaign
WHERE person_id = '82480c1dd3990578f1103374d7ff2482'
ORDER BY election_year;