-- Detalle reproducible. Consultar solo mediante ec-gold-sql.
WITH u AS (
    SELECT
        order_code,
        max(sent_date) AS sent_date,
        max(status) AS status,
        max(buyer_name) AS buyer_name,
        max(amount_clp) AS amount_clp,
        max(amount_uf) AS amount_uf,
        max(route) AS route,
        max(same_institution) AS same_institution
    FROM declared_supply_order
    WHERE supplier_rut = '76701383'
      AND person_id = (
          SELECT person_id FROM person
          WHERE full_name = 'NORA ANGELA ROSATI JEREZ'
      )
      AND timing = 'during'
    GROUP BY order_code
)
SELECT * FROM u ORDER BY sent_date, order_code;
