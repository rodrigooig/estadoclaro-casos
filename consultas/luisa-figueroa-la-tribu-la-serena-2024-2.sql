-- Corte del oro: 2026-12-22T16:39:21+00:00.
SELECT declaration_id, declaration_date, position, institution, tenure_status, source_uri
FROM panel WHERE person_id = '9900704998f6811564701b77d5933ca6'
ORDER BY declaration_date;
