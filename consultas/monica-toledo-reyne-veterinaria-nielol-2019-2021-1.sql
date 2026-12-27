-- Oro meta.build_date 2026-12-25T16:26:28+00:00; semillas y detalle.
SELECT p.full_name,s.legal_name,s.supplier_rut,s.amount_clp_during,s.amount_uf_during,s.n_orders_during,d.institution,d.position
FROM declared_supply s JOIN person p USING(person_id)
JOIN declaration d ON d.person_id=p.person_id AND d.is_current
WHERE s.article_4_stake AND s.n_orders_during>=1 AND s.amount_clp_during BETWEEN 500000 AND 2650000 AND d.institution NOT ILIKE '%MUNICIPALIDAD%'
ORDER BY s.amount_clp_during DESC;

SELECT sent_date,order_code,url,status,route,tender_code,buyer_name,amount_clp,amount_uf,same_institution
FROM declared_supply_order WHERE person_id IN (SELECT person_id FROM person WHERE full_name='MONICA LEONOR TOLEDO REYNE') AND timing='during' ORDER BY sent_date;
