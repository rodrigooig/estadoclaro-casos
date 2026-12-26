-- Oro: meta.build_date 2026-12-25T16:26:28+00:00; una fila por orden, no incluye declaración de propiedad.
SELECT order_code, sent_date, status, route, tender_code, buyer_name,
       amount_clp, amount_uf, currency, exclusion_reason, url
FROM purchase_order
WHERE supplier_rut = '78317440' AND sent_date >= DATE '2025-01-03'
ORDER BY sent_date;
