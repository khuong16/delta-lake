{{ config(
    materialized='table'
) }}

WITH aggregated_data AS (
    SELECT
        "注文番号",  
        "席種コード",  
        SUM("オプション価格") AS "total_option_price",
        COUNT(*) AS "total_order_count",
        MIN("注文日時") AS "first_order_datetime",
        MAX("注文日時") AS "last_order_datetime"
    FROM
        {{ ref('cleaned_op_data') }}
    GROUP BY
        "注文番号", "席種コード"
)

SELECT * 
FROM aggregated_data
ORDER BY "first_order_datetime"
