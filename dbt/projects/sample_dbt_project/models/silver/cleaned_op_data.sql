{{ config(
    materialized='table'
) }}

WITH cleaned_ticket_data AS (
    SELECT
        order_id AS "注文番号",
        m_seat_type_id AS "席種コード",
        ticket_order_detail_id,
        option_type AS "オプション種別",
        price AS "オプション価格",
        order_datetime AS "注文日時"
    FROM
        {{ ref('op_raw_data') }} t1
    WHERE
        div_discount_type = 0
        AND status IN (1, 2, 7)  
        AND is_internal_seat_type = 0 
        AND is_seat_hidden = 0 
        AND m_season_seat_id = 1  
        AND m_game_id IS NULL
)

SELECT * 
FROM cleaned_ticket_data
ORDER BY "注文番号"
