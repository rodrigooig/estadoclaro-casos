-- Nora Rosati: 11 órdenes únicas del proveedor declarado; excluir orden_code repetidos
-- por la presencia de una ventana para cada declaración. Gold solo por ec-gold-sql.
WITH u AS (
    SELECT
        order_code,
        max(sent_date) AS sent_date,
        max(status) AS status,
        max(buyer_name) AS buyer_name,
        max(amount_clp) AS amount_clp,
        max(amount_uf) AS amount_uf,
        max(route) AS route
    FROM declared_supply_order
    WHERE supplier_rut = '76701383'
      AND person_id = (
          SELECT person_id FROM person
          WHERE full_name = 'NORA ANGELA ROSATI JEREZ'
      )
      AND timing = 'during'
    GROUP BY order_code
)
SELECT
    count(*) AS unique_orders,
    sum(amount_clp) AS total_clp_at_source_date,
    sum(amount_uf) AS total_uf,
    min(sent_date) AS first_sent,
    max(sent_date) AS last_sent
FROM u;
