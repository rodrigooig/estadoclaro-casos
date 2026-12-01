-- EstadoClaro gold, corte 2026-11-27T21:06:24+00:00.
-- 1) DIP de Hugo Vidal y sociedades declaradas (LEFT JOIN conserva la declaración vacía).
SELECT p.full_name, d.source_id, d.declaration_date, d.start_date,
       d.position, d.institution, c.legal_name, c.company_rut,
       c.type, c.quantity, c.value_clp, c.is_controlling
FROM declaration d
JOIN person p ON p.person_id=d.person_id
LEFT JOIN company c ON c.declaration_id=d.declaration_id
WHERE d.source_id='1865600';

-- 2) Órdenes enlazadas a sociedades declaradas por el declarante en cualquier declaración.
SELECT d.source_id, d.declaration_date, d.position, ds.legal_name, ds.supplier_rut,
       ds.n_orders_during, ds.n_same_institution, ds.amount_clp_during,
       ds.first_order_date, ds.last_order_date
FROM declared_supply ds
JOIN declaration d ON d.person_id=ds.person_id
WHERE d.person_id='6694a6392190e93f9ec7572fc0ff6345';

-- 3) Servel: campaña municipal, cuenta global y resultado de auditoría.
SELECT campaign_id, election_key, office, region, territory, name, audit_status,
       has_ledger, expense_clp, expense_uf, rejected_expense_clp, rejected_expense_uf,
       reimbursement_requested_clp, fiscal_reimbursement_clp, n_self_supply,
       self_supply_clp, self_supply_rejected_clp, source_uri
FROM campaign
WHERE person_id='6694a6392190e93f9ec7572fc0ff6345';

-- 4) Línea de gasto a Audiosom SpA, RUT 76.478.186-4.
SELECT campaign_id, supplier_rut, supplier_name, document_date, amount_clp, amount_uf,
       document_type, document_number, account_label, is_rejected,
       reimbursement_type, reimbursement_requested
FROM campaign_expense
WHERE campaign_id='15c6e82ebbedd9e7675d29c486d4567c'
  AND supplier_rut='76478186';

-- 5) Proveedor agregado en el oro. purchase_order conserva detalle sólo para RUTs declarados.
SELECT supplier_rut, supplier_dv, dv_matches, name, activity, n_orders,
       first_order_date, last_order_date, amount_clp
FROM supplier
WHERE supplier_rut='76478186';

-- 6) Cruce específico del order_code que cita el informe CGR. Puede ser 0 por cobertura del modelo.
SELECT order_code, sent_date, status, supplier_rut, buyer_name, amount_clp, url
FROM purchase_order
WHERE order_code='4117-95-SE24';

-- 7) Conversión del monto de CGR en pesos a UF al 10-07-2026.
SELECT ROUND(758742525.0 / value, 2) AS amount_uf_at_report_date
FROM uf_series
WHERE date='2026-07-10';

-- 8) Corte del artefacto.
SELECT key,value FROM meta WHERE key='build_date';
