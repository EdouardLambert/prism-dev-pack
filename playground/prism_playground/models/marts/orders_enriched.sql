WITH
customers AS (
    SELECT dim_customers.*
    FROM {{ ref('dim_customers') }} AS dim_customers
)

SELECT
    orders.order_id::INTEGER,
    orders.order_date::DATE,
    orders.amount::DOUBLE,
    orders.shipping_date::DATE,
    customers.customer_name::VARCHAR,
    customers.details::JSON,
    products.product_name,
    products.category,
    promotions.promotion_name,
    promotions.discount_percent

FROM {{ ref('fct_orders') }} AS orders

LEFT JOIN customers
    ON orders.customer_id = customers.customer_id

LEFT JOIN {{ ref('dim_products') }} AS products
    ON orders.product_id = products.product_id

LEFT JOIN {{ ref('dim_promotion') }} AS promotions
    ON orders.promotion_id = promotions.promotion_id
