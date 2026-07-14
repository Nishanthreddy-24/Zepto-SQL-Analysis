drop table if exist zepto;

create table zepto(
sk_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150)NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity NUMERIC
);

--Data Exploation
select * from zepto
limit 10;
--null values
select * from zepto
where name is null;

--Distinct category
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--product in stock vs out of stock
SELECT outofstock,COUNT(sk_id)
FROM zepto
GROUP BY outofstock;

--data cleaning
SELECT * FROM zepto
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE FROM zepto
WHERE mrp = 0;

--convert rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp, discountedSellingPrice FROM zepto;

--1-Find the Top 10 best-value product based on the dicount percentage.
SELECT DISTINCT name, mrp , discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--2.What are the products with High mrp but Out of stock
SELECT DISTINCT name, mrp
FROM zepto
WHERE  outofstock = TRUE and mrp > 300
ORDER BY mrp DESC;

--3.Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice + availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--4.Find all products where MRP is greater than $500 and discount is less than 10%
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

--5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--6.Find the price per grams for products above 100g and sort_by best value.
SELECT DISTINCT name, weightingms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightingms,2)AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;

--7.Group the products into categories like low, medium, Bulk.
SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000 THEN 'Low'
	 WHEN weightingms < 5000 THEN  'Medium'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto;

--8.What is the Total Inventory weight per category.
SELECT category,
SUM(weightingms * availableQuantity)AS Total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;

