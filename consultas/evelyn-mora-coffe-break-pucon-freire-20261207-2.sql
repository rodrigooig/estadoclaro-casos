-- Compras propias por nombre del comprador en el universo retenido del proveedor.
SELECT order_code, sent_date, buyer_name, amount_clp, amount_uf, status
FROM purchase_order
WHERE supplier_rut = '76494088'
  AND upper(buyer_name) LIKE '%PADRE%CASAS%'
ORDER BY sent_date;
