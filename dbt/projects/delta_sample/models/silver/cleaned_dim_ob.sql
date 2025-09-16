{{ config(
    materialized='table',
    file_format='delta'
)}}

SELECT DISTINCT *
FROM bronze.dim_ob;