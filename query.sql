-- How to find which city has the Highest sales in SQL?
CREATE DATABASE shop_db;
USE shop_db;

CREATE TABLE sales(
product VARCHAR(50),
price INT,
city VARCHAR(50)
);

INSERT INTO sales VALUES('Shampoo',200,'Mumbai');
INSERT INTO sales VALUES('Soap',100,'Pune');
INSERT INTO sales VALUES('Oil',300,'Mumbai');
SELECT city, COUNT(*) as total_sale
FROM sales
GROUP BY city
ORDER BY total_sale DESC;
