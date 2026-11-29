-- Pantalla de pista: coincidencia societaria declarada × órdenes del RUT proveedor
SELECT p.full_name, d.position, d.institution, cs.supplier_rut, cs.legal_name,
       COUNT(DISTINCT po.order_code) AS n_orders,
       ROUND(SUM(po.amount_clp)) AS amount_clp,
       SUM(CASE WHEN po.is_direct_award THEN 1 ELSE 0 END) AS direct_orders,
       MIN(po.sent_date) AS first_order, MAX(po.sent_date) AS last_order
FROM company_supply cs
JOIN person p USING (person_id)
JOIN declaration d USING (declaration_id)
JOIN purchase_order po
  ON po.supplier_rut = cs.supplier_rut
 AND po.sent_date BETWEEN cs.window_start AND CAST(cs.window_end AS DATE)
WHERE po.status NOT IN ('Cancelada', 'Cancelado') AND po.amount_clp > 0
GROUP BY ALL
HAVING COUNT(DISTINCT po.order_code) >= 4 AND SUM(po.amount_clp) >= 30000000
ORDER BY SUM(po.amount_clp) DESC
LIMIT 35;

-- Confirmación del registro declarado y valores por fotografía
SELECT d.declaration_date, d.source_id, d.position, d.institution,
       c.legal_name, c.company_rut, c.value_clp, c.quantity,
       c.is_controlling, c.acquisition_date
FROM company_supply cs
JOIN company c USING (declaration_id, asset_id)
JOIN declaration d USING (declaration_id)
JOIN person p ON p.person_id = cs.person_id
WHERE p.full_name = 'ALBERTO RÍOS MORENO' AND cs.supplier_rut = '92580000'
ORDER BY d.declaration_date;

-- Orden primaria intentada (el portal bloqueó la lectura con HTTP 403)
SELECT order_code, url, sent_date, buyer_name, supplier_rut, supplier_name,
       amount_clp, status, route, main_rubro
FROM purchase_order WHERE order_code = '425-1918-SE19';

-- Cruce con pagos de campaña indexados, para el mismo RUT proveedor
SELECT * FROM campaign_expense WHERE supplier_rut = '92580000';
