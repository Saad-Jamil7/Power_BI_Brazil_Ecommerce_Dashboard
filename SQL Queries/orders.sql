use olist;
CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

select * from order_items where order_status = 'delivered';

SELECT
    o.order_id,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    COALESCE(c.customer_state, 'Unknown') AS customer_state,
    s.seller_state,
    ct.product_category_name_english,
    oi.price,
    oi.freight_value,
    p.payment_type,
    COALESCE(p.payment_value, 0) AS payment_value,
    r.review_score,
    DATEDIFF(
        o.order_delivered_customer_date,
        o.order_purchase_timestamp
    ) AS delivery_days,
    DATEDIFF(
       o.order_delivered_customer_date,
        o.order_estimated_delivery_date
    ) AS delivery_delay
FROM orders o
left JOIN customers c ON o.customer_id = c.customer_id
left JOIN order_items oi ON o.order_id = oi.order_id
left JOIN sellers s ON oi.seller_id = s.seller_id
left JOIN products pr ON oi.product_id = pr.product_id
left JOIN category_translation ct
    ON pr.product_category_name = ct.product_category_name
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  ;
  
  update orders
  set customer_state = 'Unknown' where customer_state is null;
  