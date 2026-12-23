-- Oro de EstadoClaro, corte meta.build_date 2026-12-22T16:39:21+00:00.
-- Ordenes atribuidas dentro de la ventana de declaración, una fila por orden.
select o.order_code,d.source_id,d.declaration_date,o.legal_name,o.supplier_rut,
       o.participation_type,o.is_controlling,o.article_4_stake,o.sent_date,o.status,
       o.route,o.buyer_name,o.amount_clp,o.amount_uf,o.same_institution,o.url
from declared_supply_order o join declaration d on d.declaration_id=o.declaration_id
where o.person_id='6d6036fb3cf670839697dceb08a3d291'
  and o.is_primary_for_person and o.timing='during' and o.exclusion_reason is null
order by o.sent_date;
