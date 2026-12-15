-- ec-gold-sql; meta.build_date 2026-12-12T02:23:16+00:00
-- Una fila por orden en la ventana primaria, sin duplicar declaraciones.
SELECT d.order_code, d.sent_date, d.status, d.route, d.buyer_name,
       d.amount_clp, d.amount_uf, d.same_institution, d.url
FROM declared_supply_order d JOIN person p USING(person_id)
WHERE p.full_name = 'MARÍA JULIA VILLALOBOS GUZMÁN'
  AND d.supplier_rut = '76730107'
  AND d.is_primary_for_person AND d.timing = 'during'
ORDER BY d.sent_date;
