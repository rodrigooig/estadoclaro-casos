-- Oro corte 2026-12-18T15:44:50+00:00. Búsqueda acotada por nombre de comprador.
SELECT DISTINCT order_code,sent_date,buyer_name,amount_clp,amount_uf,status,route
FROM purchase_order WHERE supplier_rut='77751621' AND exclusion_reason IS NULL
 AND (upper(buyer_name) LIKE '%TELEVISION%' OR upper(buyer_name) LIKE '%TELEVISIÓN%');
