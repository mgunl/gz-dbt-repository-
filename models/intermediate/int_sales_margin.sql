select 

s.*, p.purchase_price, 

{{purchase_cost('s.quantity', 'p.purchase_price')}} as purchase_cost,

(s.revenue - {{purchase_cost('s.quantity', 'p.purchase_price') }}) as margin

from {{ref("stg_raw_sales__sales")}} as s

join {{ref('stg_raw_sales__products')}} as p

using(products_id)
