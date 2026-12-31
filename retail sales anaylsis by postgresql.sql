--Retail sales analysis project

--1. create table
DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(15),
age INT,
category VARCHAR(15),
price_per_unit FLOAT,
quantiy FLOAT,
cogs FLOAT,
total_sale FLOAT
);

ALTER TABLE public.retail_sales
RENAME COLUMN transactions_id TO transaction_id;

ALTER TABLE public.retail_sales
RENAME COLUMN quantiy TO quantity;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'retail_sales'
AND table_schema = 'public'
ORDER BY ordinal_position;

--view table
SELECT * FROM retail_sales;

SELECT COUNT(*)
FROM public.retail_sales;

--2. data cleaning

--check records containing null values
SELECT * FROM retail_sales 
WHERE transaction_id IS NULL

SELECT * FROM retail_sales 
WHERE transaction_id IS NULL
 OR sale_date IS NULL
 OR sale_time IS NULL
 OR customer_id IS NULL
 OR gender IS NULL
 OR age IS NULL
 OR category IS NULL
 OR price_per_unit IS NULL
 OR quantity IS NULL
 OR cogs IS NULL
 OR total_sale IS NULL;

--delete rows containing
--null values
DELETE FROM retail_sales 
WHERE transaction_id IS NULL
 OR sale_date IS NULL
 OR sale_time IS NULL
 OR customer_id IS NULL
 OR gender IS NULL
 OR age IS NULL
 OR category IS NULL
 OR price_per_unit IS NULL
 OR quantity IS NULL
 OR cogs IS NULL
 OR total_sale IS NULL;

 UPDATE retail_sales SET gender = 'Male' WHERE gender = 'M';
UPDATE retail_sales SET gender = 'Female' WHERE gender = 'F'; 

--3. data analysis part and business questions

--Q1. Retrieve trans made on nov5 2022
SELECT * FROM retail_sales WHERE sale_date = '2022-11-05';

--Q.2 identify clothing trans with quqntity greater than 2 during nov 2022
SELECT * FROM retail_sales WHERE category = 'Clothing'
AND quantity > 2 
AND sale_date >= '2022-11-01'
AND sale_date < '2022-12-01'
ORDER BY quantity;

--Q.3 cal total sales revenue and trans counts for each category
SELECT DISTINCT category FROM retail_sales;

SELECT category, SUM(total_sale) AS Total_sales_revenue, COUNT(transaction_id) AS Transaction_count
FROM retail_sales GROUP BY category;

--Q.4 cal the average age of cust purcharsing beauty products
SELECT ROUND(AVG(age), 2) AS avg_cust_age FROM retail_sales
WHERE category = 'Beauty';

--Q.5 identify trans with sales exceeding 1000
SELECT * FROM retail_sales WHERE total_sale > 1000
ORDER BY total_sale DESC;

--Q.6 compare trans counts by gender and product category
SELECT category, gender, COUNT(transaction_id) AS Total_trans FROM retail_sales
GROUP BY category, gender;

--Q.7 identify the best selling month in each year based on total revenue
WITH monthly_sales AS (
    SELECT
	EXTRACT(YEAR FROM sale_date) AS year,
	EXTRACT(MONTH FROM sale_date) AS month,
	SUM(total_sale) AS total_sales,
	RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY SUM(total_sale) DESC
	           ) AS rnk
			   FROM retail_sales
			   GROUP BY 1,2
			   )
			   SELECT * FROM monthly_sales
			   WHERE rnk=1;

--Q.8 identify the customers with highest total spending
SELECT customer_id, SUM(total_sale) AS total_sales FROM retail_sales
GROUP BY customer_id 
ORDER BY total_sales DESC LIMIT 5;

--Q.9 cal the number of unique cust purchasing from each category
SELECT category, COUNT(DISTINCT customer_id) AS unique_customers FROM retail_sales
GROUP BY category;

--Q.10 analyze trans counts across morning, afternoon and evening shifts
SELECT 
     CASE
	     WHEN sale_time<'12:00:00' THEN 'Morning'
		 WHEN sale_time<'18:00:00' THEN 'Afternoon'
		 ELSE 'Evening'
		 END AS shift,
		 COUNT(*) AS total_orders
		 FROM retail_sales
		 GROUP BY shift
		 ORDER BY total_orders DESC;