-- Filas primarias del par: una fila por OC, durante la ventana de la declaración 2020, evitando duplicados de otras ventanas.
SELECT o.sent_date,o.order_code,o.buyer_name,o.amount_clp,o.amount_uf,o.status,o.route,o.url,o.timing
FROM declared_supply_order o JOIN person p USING(person_id)
WHERE p.full_name='ALVARO LAVIN ALIAGA' AND o.supplier_rut='76113351' AND o.timing='during' AND o.is_primary_for_person
ORDER BY o.sent_date;
SELECT count(DISTINCT order_code) AS n, sum(amount_clp) AS clp, sum(amount_uf) AS uf
FROM declared_supply_order WHERE person_id='a3e6c1542a1712aba57a9a28a1e7bb29' AND supplier_rut='76113351' AND timing='during' AND is_primary_for_person;
