{{ config(materialized='table') }}

WITH distinct_commandes AS (
    SELECT DISTINCT
        order_id AS commande_ID,
        order_priority AS priorite_commande,
        order_date AS date_commande,
        ship_date AS date_expedition,
        ship_mode AS mode_expedition
    FROM {{ source('DBT_DBT34', 'SUPERMARCHE') }}
)

SELECT *
FROM distinct_commandes