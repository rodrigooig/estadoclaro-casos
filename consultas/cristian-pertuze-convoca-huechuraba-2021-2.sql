-- Una fila por orden de la ventana, con el RUT y fuente de declaración.
SELECT o.order_code,o.url,o.sent_date,o.status,o.route,o.tender_code,
       o.buyer_name,o.amount_clp,o.amount_uf,o.same_institution,
       d.source_id,d.declaration_date,d.position,d.institution
FROM declared_supply_order o JOIN declaration d USING(declaration_id)
WHERE o.person_id='e3559aa407e20971432c8841531bd5cc'
  AND o.timing='during' AND o.is_primary_for_person AND o.exclusion_reason IS NULL
ORDER BY o.amount_clp DESC;
