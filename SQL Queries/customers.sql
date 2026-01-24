use olist;
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50) NOT NULL,
    customer_zip_code_prefix VARCHAR(10),
    customer_city VARCHAR(100),
    customer_state CHAR(2)
);
select * from customers where customer_id is null ;

-- Check if you have zip codes for the NULL states
SELECT customer_id, customer_zip_code_prefix 
FROM customers 
WHERE customer_state IS NULL;