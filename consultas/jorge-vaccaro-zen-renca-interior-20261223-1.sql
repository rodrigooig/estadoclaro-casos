-- ec-gold-sql, corte 2026-12-22T16:39:21+00:00
-- Las órdenes se desduplican por código y se muestran por separado.
SELECT DISTINCT o.order_code, o.sent_date, o.status, o.route,
       o.amount_clp, o.amount_uf, o.buyer_name, o.same_institution,
       o.timing, o.url
FROM declared_supply_order o JOIN person p USING (person_id)
WHERE p.full_name = 'JORGE EDUARDO VACCARO COLLAO'
  AND o.supplier_rut = '77913860' AND o.timing = 'during'
ORDER BY o.sent_date;
