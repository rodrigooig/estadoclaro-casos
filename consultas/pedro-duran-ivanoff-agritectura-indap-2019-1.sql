-- Corte oro: 2026-12-22T16:39:21+00:00; una fila primaria por OC.
select order_code,sent_date,status,buyer_name,route,amount_clp,amount_uf,timing,same_institution,url
from declared_supply_order
where person_id='a453e5fefd2a2013b4e1f2b7f2b2e894' and is_primary_for_person
order by sent_date;
select * from company where declaration_id in
 (select declaration_id from declaration where person_id='a453e5fefd2a2013b4e1f2b7f2b2e894');
