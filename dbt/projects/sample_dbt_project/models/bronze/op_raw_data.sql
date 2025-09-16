{{ config(
    materialized='table'
) }}

SELECT
    od.id AS order_id,
    td.id AS ticket_order_detail_id,
    t1.option_type,
    t1.price,
    od.order_datetime,
    od.div_discount_type,
    od.status,
    od.order_code,
    dd.id,
    dd.is_internal_seat_type,
    dt.is_seat_hidden,
    dt.m_season_seat_id,
    dt.m_game_id,
    dt.m_seat_type_id
FROM
    {{ source('tri_schema', 't_ticket_order_details_options') }} t1  
JOIN {{ source('tri_schema', 't_ticket_order_details') }} td  
    ON td.id = t1.t_ticket_order_detail_id
JOIN {{ source('tri_schema', 't_ticket_orders') }} od  
    ON od.id = td.t_ticket_order_id
JOIN {{ source('tri_schema', 'd_tickets') }} dt  
    ON dt.id = td.d_ticket_id
JOIN {{ source('tri_schema', 'd_ticket_details') }} dd  
    ON dd.d_ticket_id = dt.id