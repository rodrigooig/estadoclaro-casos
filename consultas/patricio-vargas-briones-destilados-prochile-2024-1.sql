-- Oro de solo lectura; corte 2026-12-22T16:39:21+00:00.
-- Compras de la sociedad declarada: la tabla purchase_order no prueba vigencia de participación.
select order_code, url, sent_date, status, route, supplier_rut, supplier_dv,
       buyer_name, amount_clp, amount_uf, currency, exclusion_reason
from purchase_order where supplier_rut = '77322616' order by sent_date;

-- Órdenes que el oro atribuye a la ventana de declaración.
select declaration_id, order_code, sent_date, timing, same_institution,
       amount_clp, amount_uf, is_primary_for_person
from declared_supply_order
where person_id = '7cb3b422cf8bd4512a10485b57e79937'
order by sent_date;
