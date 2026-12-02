-- Consulta semilla que seleccionó la pista (ec-gold-sql, solo lectura):
SELECT DISTINCT p.full_name, c.office, c.region, c.audit_status,
       css.legal_name, css.amount_clp, css.amount_uf, css.is_rejected,
       css.reimbursement_type, css.description, css.person_id
FROM campaign_self_supply css
JOIN campaign c USING (campaign_id)
JOIN person p ON p.person_id = css.person_id
WHERE c.election_year = 2024
  AND css.amount_clp >= 500000
ORDER BY css.amount_clp DESC
LIMIT 30;

-- Corte de oro: 2026-11-27T21:06:24+00:00
-- Fuente: ec-gold-sql (solo lectura).
-- Identidad, participación declarada y estado de la rendición Servel:
SELECT p.full_name, d.source_id, d.declaration_date, d.position, d.institution,
       c.legal_name, c.company_rut, c.quantity, c.is_controlling, c.value_clp,
       css.amount_clp, css.amount_uf, css.is_rejected, css.reimbursement_type,
       camp.audit_status, camp.source_uri
FROM campaign_self_supply css
JOIN campaign camp USING (campaign_id)
JOIN person p ON p.person_id = css.person_id
JOIN declaration d ON d.declaration_id = css.declaration_id
JOIN company c ON c.declaration_id = d.declaration_id AND c.asset_id = css.asset_id
WHERE p.full_name = 'MARCOS JOSE GATICA EMPARANZA'
  AND c.company_rut = '79795080';

-- Órdenes de Mercado Público a la sociedad en el año de campaña:
SELECT order_code, sent_date, buyer_name, status, amount_clp, amount_uf, route, url
FROM purchase_order
WHERE supplier_rut = '79795080'
  AND sent_date >= DATE '2024-01-01'
  AND sent_date < DATE '2025-01-01'
ORDER BY sent_date;

-- Compras por ese RUT tras el comienzo del período municipal (pre-run, no dato externo):
SELECT order_code, sent_date, buyer_name, status, amount_clp, amount_uf, route, url
FROM purchase_order
WHERE supplier_rut = '79795080'
  AND sent_date >= DATE '2024-12-06'
ORDER BY sent_date;

-- Corte usado en el informe:
SELECT key, value FROM meta WHERE key = 'build_date';
