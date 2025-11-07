SET search_path TO sale;
CREATE TABLE products(
product_id SERIAL PRIMARY KEY NOT NULL UNIQUE,
product_name VARCHAR(50),
category VARCHAR(50)
);
CREATE TABLE orders(
order_id SERIAL PRIMARY KEY NOT NULL UNIQUE,
product_id INT,
quanlity INT,
total_price INT,
FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO products (product_id, product_name, category) VALUES
(1, 'Laptop Dell', 'Electronics'),
(2, 'IPhone 15', 'Electronics'),
(3, 'Bàn học gỗ', 'Furniture'),
(4, 'Ghế xoay', 'Furniture');

INSERT INTO orders (order_id, product_id, quanlity, total_price) VALUES
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

WITH ProductRevenue AS (
    SELECT product_id, 
    SUM(total_price) AS total_revenue FROM orders
    GROUP BY product_id
)
SELECT p.product_name, pr.total_revenue
FROM products p
JOIN ProductRevenue pr ON p.product_id = pr.product_id
WHERE pr.total_revenue = (
SELECT MAX(total_revenue) FROM ProductRevenue
);

SELECT p.category, 
SUM(o.total_price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;
	
( WITH ProductRevenue AS (
        SELECT product_id, 
        SUM(total_price) AS total_revenue
        FROM orders
        GROUP BY product_id
    )
    SELECT DISTINCT p.category
    FROM products p
    JOIN ProductRevenue pr ON p.product_id = pr.product_id
    WHERE pr.total_revenue = (SELECT MAX(total_revenue) FROM ProductRevenue)

)

INTERSECT
(
    SELECT p.category
    FROM products p
    JOIN orders o ON p.product_id = o.product_id
    GROUP BY p.category
    HAVING SUM(o.total_price) > 3000
);