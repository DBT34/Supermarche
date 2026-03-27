{{ config(materialized='table') }}

SELECT
    ID_Lieu,
    Etats,
    Pays,
    Magasin,
    Region
FROM {{ source('DBT_DBT34', 'SUPERMARCHE') }}