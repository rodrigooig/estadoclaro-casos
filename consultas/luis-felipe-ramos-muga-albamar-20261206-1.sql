-- Oro, meta.build_date 2026-12-04T19:31:03+00:00. Una fila por código en el cruce consultado.
SELECT count(DISTINCT s.order_code) AS ordenes, sum(s.amount_clp) AS pesos,
       round(sum(s.amount_uf),2) AS uf, count(DISTINCT s.buyer_name) AS compradores,
       count(*) FILTER (WHERE s.same_institution) AS misma_institucion,
       count(*) FILTER (WHERE s.same_institution IS NULL) AS indeterminada,
       min(s.sent_date) AS primera, max(s.sent_date) AS ultima
FROM declared_supply_order s JOIN person p USING(person_id)
WHERE p.full_name='LUIS FELIPE RAMOS MUGA' AND s.supplier_rut='77087408'
  AND s.timing='during' AND s.exclusion_reason IS NULL AND s.is_primary_for_person;

SELECT d.declaration_date,d.start_date,d.position,d.institution,d.source_id,c.*
FROM company c JOIN declaration d USING(declaration_id) JOIN person p USING(person_id)
WHERE p.full_name='LUIS FELIPE RAMOS MUGA' AND c.company_rut='77087408'
ORDER BY declaration_date;

SELECT s.order_code,s.sent_date,s.amount_clp,s.amount_uf,s.status,s.route,
       s.tender_code,s.buyer_name,s.same_institution,s.url
FROM declared_supply_order s JOIN person p USING(person_id)
WHERE p.full_name='LUIS FELIPE RAMOS MUGA' AND s.supplier_rut='77087408'
  AND s.timing='during' AND s.exclusion_reason IS NULL AND s.is_primary_for_person
ORDER BY s.sent_date;
