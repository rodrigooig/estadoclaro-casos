-- Oro meta.build_date 2026-12-12T02:23:16+00:00; ec-gold-sql, solo lectura.
-- Una fila por código y datos de orden; durante = ventana de declaración, no prueba de cargo.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.buyer_name,
       o.amount_clp, o.amount_uf, o.route
FROM declared_supply_order o
JOIN declarant d USING (person_id)
WHERE d.full_name = 'MIGUEL ANGEL REBOLLEDO GONZÁLEZ'
  AND o.supplier_rut = '76939260'
  AND o.timing = 'during'
ORDER BY o.sent_date;
