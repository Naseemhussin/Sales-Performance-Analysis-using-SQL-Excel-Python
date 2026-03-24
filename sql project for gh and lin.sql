create database Sales_vs_Target;
USE Sales_vs_Target;
CREATE TABLE sales_data (
    id INT PRIMARY KEY,
    product_name VARCHAR(100),
    tp_price DECIMAL(10,2),
    target INT,
    achievement INT,
    sale_month VARCHAR(20)
);
INSERT INTO sales_data VALUES
(1, 'Panadol', 50, 1000, 800, 'January'),
(2, 'Panadol', 50, 1200, 1100, 'February'),
(3, 'Brufen', 30, 900, 700, 'January'),
(4, 'Brufen', 30, 1000, 950, 'February');
INSERT INTO sales_data VALUES
(5, 'Aqua-Vit Sachets
', 207.4, 300, 77, 'January'),
(6, 'Aqua-Vit Sachets
', 207.4, 200, 177, 'february'),
(7, 'Cofex Syrup', 75, 15000, 2698, 'january'),
(8, 'Cofex Syrup', 75, 20000, 7124, 'febuary'),
(9, 'Dermopaque Cream
', 170, 100, 39, 'January'),
(10, 'Dermopaque Cream
', 170, 100, 23, 'febuary'),
(11, 'Encid
', 70, 18000, 3068, 'janruary'),
(12, 'Encid 
', 70, 18000, 3730, 'february');
SELECT * FROM sales_data;
SELECT 
    product_name,
    sale_month,
    target,
    achievement,
    (achievement * 100 / target) AS percentage
FROM sales_data;
SELECT 
    sale_month,
    SUM(target) AS total_target,
    SUM(achievement) AS total_achievement,
    (SUM(achievement) * 100.0 / SUM(target)) AS percentage
FROM sales_data
GROUP BY sale_month;
SELECT 
    product_name,
    SUM(target) AS total_target,
    SUM(achievement) AS total_achievement,
    (SUM(achievement) * 100.0 / SUM(target)) AS percentage
FROM sales_data
GROUP BY product_name;
SELECT 
    product_name,
    sale_month,
    target,
    achievement,
    CASE 
        WHEN achievement >= target THEN 'Achieved'
        ELSE 'Not Achieved'
    END AS status
FROM sales_data;
SELECT 
    product_name,
    SUM(achievement) AS total_sales
FROM sales_data
GROUP BY product_name
ORDER BY total_sales DESC;

CREATE TABLE medi (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);
SELECT 
    m.product_name,
    s.sale_month,
    s.target,
    s.achievement
FROM sales s
INNER JOIN medi m
ON s.product_id = m.product_id;




