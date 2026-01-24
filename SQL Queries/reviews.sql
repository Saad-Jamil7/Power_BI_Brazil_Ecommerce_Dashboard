use olist ;
CREATE TABLE reviews (
    review_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);
select * from reviews ;

SELECT
    COUNT(*) AS total_orders,
    COUNT(r.review_score) AS reviewed_orders,
    COUNT(r.review_score) * 100.0 / COUNT(*) AS review_rate_percent
FROM orders o
LEFT JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered';
