-- Semilla: coincidencia sociedad declarada × órdenes mismo organismo, usando el oro publicado.
SELECT p.full_name, d.institution, d.position, d.declaration_date, d.source_id,
       ds.legal_name, ds.supplier_rut, ds.participation_type, ds.is_controlling,
       ds.article_4_stake, ds.n_orders_during, ds.n_orders_after,
       o.order_code, o.sent_date, o.status, o.amount_clp, o.amount_uf,
       o.route, o.is_direct_award, o.buyer_name, o.url, o.timing, o.exclusion_reason,
       w.window_start, w.window_end, w.closed_by
FROM declared_supply_order o
JOIN declaration d ON d.declaration_id = o.declaration_id
JOIN person p ON p.person_id = d.person_id
JOIN declared_supply ds ON ds.person_id = o.person_id AND ds.supplier_rut = o.supplier_rut
JOIN declaration_window w ON w.declaration_id = o.declaration_id
WHERE o.person_id = 'b712cd0902270a6cede3bbb52222f3e8'
  AND o.supplier_rut = '76243202'
  AND o.same_institution = TRUE
ORDER BY o.sent_date;
