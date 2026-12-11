-- Una fila por declaración y orden: verificar códigos únicos antes de sumar.
SELECT o.order_code,o.sent_date,o.status,o.buyer_name,o.route,o.amount_clp,
       o.amount_uf,o.url,o.same_institution,o.declaration_id
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='RICARDO HUMBERTO ESPINOZA ALVARADO'
  AND o.timing='during' AND o.exclusion_reason IS NULL
ORDER BY sent_date;
