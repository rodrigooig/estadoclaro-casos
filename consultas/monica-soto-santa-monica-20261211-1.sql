-- Oro solo lectura, corte 2026-12-08T21:18:57+00:00.
-- Tres órdenes contrastadas individualmente; no deducir pagos ni utilidad personal.
SELECT order_code, sent_date, buyer_name, supplier_rut, status, route,
       amount_clp, amount_uf, tender_code, url
FROM purchase_order
WHERE order_code IN ('3836-109-SE18', '3908-170-SE19', '1658-3620-SE19')
ORDER BY sent_date;
