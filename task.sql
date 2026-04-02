CREATE DATABASE IF NOT EXISTS db_hw_03;
USE db_hw_03;

-- p1_1
SELECT * FROM products;
-- p1_2
SELECT name, phone FROM shippers;

-- p2
SELECT
    AVG(price) AS average_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;

-- p3
SELECT DISTINCT category_id, price
FROM products
ORDER BY price DESC
LIMIT 10;

-- p4
SELECT COUNT(*) AS products_count
FROM products
WHERE price BETWEEN 20 AND 100;

-- p5
SELECT
    supplier_id,
    COUNT(*) AS products_count,
    AVG(price) AS average_price
FROM products
GROUP BY supplier_id;