-- Ventana declarada y proveedor exacto (RUT cuerpo) en el oro; una fila por OC vigente.
SELECT
  ds.person_id, d.full_name, ds.legal_name, ds.supplier_rut, ds.supplier_dv,
  ds.n_orders_during, ds.n_same_institution, ds.n_direct_award,
  ds.amount_clp_during, ds.amount_uf_during, ds.first_order_date, ds.last_order_date,
  po.order_code, po.sent_date, po.status, po.buyer_name, po.amount_clp, po.amount_uf, po.url
FROM declared_supply ds
JOIN declarant d USING (person_id)
LEFT JOIN purchase_order po
  ON po.supplier_rut = ds.supplier_rut
 AND po.sent_date BETWEEN DATE '2026-10-01' AND DATE '2026-11-30'
WHERE ds.person_id = 'abc5895bdcd236d46d9d3c81cb8a2de0'
  AND ds.supplier_rut = '76574901'
ORDER BY po.sent_date;

-- Verifica agregada de la ventana de órdenes del proveedor.
SELECT count(*) AS n_orders,
       sum(amount_clp) AS total_clp,
       sum(amount_uf) AS total_uf,
       count(*) FILTER (WHERE is_direct_award) AS n_direct
FROM purchase_order
WHERE supplier_rut = '76574901'
  AND sent_date BETWEEN DATE '2026-10-01' AND DATE '2026-11-30';
