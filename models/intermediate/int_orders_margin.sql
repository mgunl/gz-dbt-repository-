select 
    orders_id,
    date_date,
    sum (revenue) as total_revenue,
    sum(quantity) as total_quantity,
    sum(purchase_cost) as total_purchase_cost,
    sum(margin) as total_margin 

from {{ ref('int_sales_margin') }}

group by orders_id, date_date

order by orders_id desc