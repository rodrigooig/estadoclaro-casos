-- Órdenes únicas del proveedor en período delimitado por fotos DIP; no prueba titularidad continua.
SELECT order_code,sent_date,buyer_name,amount_clp,amount_uf,status,route,url,exclusion_reason
FROM purchase_order WHERE supplier_rut='81290800' AND sent_date BETWEEN DATE '2023-01-04' AND DATE '2024-06-18'
ORDER BY amount_clp DESC LIMIT 8;
SELECT count(*) AS ordenes FROM purchase_order WHERE supplier_rut='81290800' AND buyer_name ILIKE '%SAN FERNANDO%' AND sent_date BETWEEN DATE '2023-01-04' AND DATE '2024-06-18';
