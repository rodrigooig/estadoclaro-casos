-- La fila es semilla sin corroboración en la orden primaria.
SELECT order_code,sent_date,buyer_name,supplier_name,supplier_rut,supplier_dv,status,route,amount_clp,amount_uf,main_rubro,url
FROM purchase_order WHERE supplier_rut='78169620' ORDER BY sent_date;
