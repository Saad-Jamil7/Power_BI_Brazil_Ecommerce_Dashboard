use olist;
-- 1.Total Revenue
SELECT SUM(oi.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

-- 2.Total Freight Value
SELECT SUM(oi.freight_value) as Total_Freight_Value FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
;

SELECT
    COUNT(*) AS total_orders
FROM orders o
WHERE o.order_status = 'delivered'
ORDER BY total_orders DESC
LIMIT 5;

-- 3.Top 5 States by No. Of Order 
SELECT
    c.customer_state,
    COUNT(*) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

-- 4.Average delivery days
SELECT AVG(  DATEDIFF(
        order_estimated_delivery_date,
        order_delivered_customer_date
    )) AS average_delivery_delay,
     AVG(  DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )) AS average_delivery_days
    FROM orders;
    
    -- 5.Average Delivery Date By State
  select c.customer_state ,
  AVG(DATEDIFF(o.order_delivered_customer_date,
  o.order_purchase_timestamp))
   as avg_delivery_days,
   AVG(DATEDIFF(o.order_estimated_delivery_date,
   o.order_delivered_customer_date))
   as avg_estimated_days
  from orders o
  join customers c on o.customer_id = c.customer_id
  where o.order_status = 'delivered'
  group by c.customer_state
  order by avg_estimated_days desc
  ;
    
    -- 6. Review rate
SELECT AVG(r.review_score) AS avg_rating
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND r.review_score IS NOT NULL;
  
  -- 7. Review rate by State
  SELECT AVG(r.review_score) AS avg_rating,c.customer_state
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
join customers c on o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND r.review_score IS NOT NULL
  group by customer_state
  order by avg_rating desc
limit 10;

-- 8. Revenue By Product
select coalesce(ct.product_category_name_english,'Uncategorized') as Product_Category,
sum(oi.price) as Revenue
from order_items oi
join products pr on oi.product_id = pr.product_id
left JOIN category_translation ct
ON pr.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english 
ORDER BY revenue DESC
LIMIT 10;

-- 9. Monthly and Yearly Revenue
select date_format(o.order_purchase_timestamp, '%Y-%m') as month,
sum(oi.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
order by month 
;

select date_format(o.order_purchase_timestamp, '%Y') as year,
sum(oi.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY year
order by revenue desc
;
-- 10. Customer Revenue
select  coalesce (c.customer_state,'Unknown') as customer_state, 
sum(oi.price) as revenue
from orders o
left join customers c on o.customer_id = c.customer_id
join order_items oi on oi.order_id = o.order_id
where order_status = 'delivered'
GROUP BY c.customer_state
order by revenue desc;

-- 11. Seller Revenue
select  s.seller_state ,
sum(oi.price) as revenue
from orders o
join order_items oi on oi.order_id = o.order_id
join sellers s on oi.seller_id = s.seller_id
where order_status = 'delivered'
GROUP BY s.seller_state
order by revenue desc;

-- 12. Late Orders
SELECT COUNT(*) AS late_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date > order_estimated_delivery_date;
  
 -- 13. Payment Method Percentage
 
   SELECT
    p.payment_type,
    COUNT(*) AS payment_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS payment_percentage
FROM orders o
JOIN payments p 
    ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY payment_percentage DESC;

 --  Payment Method Percentage By State
  SELECT
    customer_state,
    payment_type,
    payment_count,
    ROUND(
        payment_count * 100
        / SUM(payment_count) OVER (PARTITION BY customer_state),
        2
    ) AS payment_percentage
FROM (
    SELECT
        c.customer_state,
        p.payment_type,
        COUNT(*) AS payment_count
    FROM orders o
    JOIN customers c 
        ON o.customer_id = c.customer_id
    JOIN payments p 
        ON o.order_id = p.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_state, p.payment_type
) t
ORDER BY  customer_state,payment_type DESC;

-- 15. Average Order Value
SELECT 
SUM(oi.price)/COUNT(DISTINCT o.order_id) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

-- 16. Revenue By Payment Method
select p.payment_type,sum(oi.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join payments p on o.order_id = p.order_id
where o.order_status = 'delivered'
group by p.payment_type
order by revenue desc;



select sum(payment_value) from payments;

