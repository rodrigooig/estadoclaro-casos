-- Oro corte 2026-12-22T16:39:21+00:00; ejecutar con ec-gold-sql.
-- Una orden puede aparecer varias veces por distintas declaraciones/timing: no sumar filas.
select distinct o.order_code, o.sent_date, o.buyer_name, o.supplier_rut,
       o.amount_clp, o.amount_uf, o.status, o.route, o.timing,
       o.same_institution, o.url
from declared_supply_order o join declarant d using(person_id)
where d.full_name = 'CHRISTIAN RODOLFO DROGUETT CAMPOS'
order by o.sent_date, o.order_code, o.timing;
