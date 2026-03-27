{{ config(materialized='table') }}

WITH distinct_lieux AS (
    SELECT DISTINCT
        state AS etat,
        country AS pays,
        market AS magasin,
        region
    FROM {{ source('DBT_DBT34', 'SUPERMARCHE') }}
)

SELECT
    ROW_NUMBER() OVER (ORDER BY etat, pays, magasin, region) AS ID_Lieu,
    etat,
    pays,
    magasin,
    region
FROM distinct_lieux