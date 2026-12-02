-- Corte oro: meta.build_date = 2026-11-27T21:06:24+00:00
-- Hechos: identidad, participación declarada vigente y compras de los mismos RUT/códigos.
SELECT p.full_name, ds.supplier_rut, ds.supplier_dv, ds.legal_name,
       ds.is_controlling, ds.n_orders_during, ds.amount_clp_during,
       ds.amount_uf_during, ds.n_buyers, ds.n_same_institution,
       d.declaration_id, d.declaration_date, d.institution, d.position
FROM declared_supply ds
JOIN person p USING (person_id)
JOIN declaration d USING (person_id)
WHERE ds.supplier_rut = '76164688'
  AND p.full_name = 'JORGE GABRIEL GONZALEZ SALAZAR'
  AND d.declaration_id = 'declaracion_f0e866abbb63e4e513ca92f83bdfd9fa';

SELECT order_code, sent_date, status, route, amount_clp, amount_uf,
       buyer_name, supplier_name, supplier_rut, url, tender_code
FROM purchase_order
WHERE supplier_rut = '76164688'
  AND order_code IN ('765-303-SE24', '809-116-SE24')
ORDER BY sent_date;
