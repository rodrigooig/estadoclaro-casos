-- Oro: meta.build_date 2026-12-22T16:39:21+00:00. Identidad enlazada por person_id y sociedad por RUT.
SELECT person_id, declaration_id, supplier_rut, legal_name, is_controlling,
       order_code, sent_date, status, route, is_direct_award, is_agile,
       buyer_name, amount_clp, amount_uf, timing, same_institution, url
FROM declared_supply_order
WHERE person_id = 'e880248bcc1d5c86b0baebe532770939'
  AND supplier_rut = '77195434' AND is_primary_for_person
ORDER BY sent_date;
