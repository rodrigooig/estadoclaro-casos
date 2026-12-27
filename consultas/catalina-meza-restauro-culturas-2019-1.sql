-- Oro corte 2026-12-25T16:26:28+00:00. Ejecución: ec-gold-sql consultas/catalina-meza-restauro-culturas-2019-1.sql
SELECT o.order_code,o.url,o.sent_date,o.status,o.route,o.tender_code,o.buyer_name,o.supplier_rut,o.legal_name,o.amount_clp,o.amount_uf,o.same_institution,o.timing
FROM declared_supply_order o
WHERE o.person_id='4f35826d01b5c1861d9c1424555cb61c' AND o.timing='during' AND o.exclusion_reason IS NULL;
