--SQL Retail Sales Analysis 
DROP TABLE IF EXISTS RETAIL_SALES;
CREATE TABLE RETAIL_SALES(
TRANSACTIONS_ID INT PRIMARY KEY,
SALE_DATE DATE,
SALE_TIME TIME,
CUSTOMER_ID INT,
GENDER VARCHAR(15),
AGE	INT,
CATEGORY VARCHAR(15),
QUANTITY INT,
PRICE_PE_UNIT FLOAT,
COGS FLOAT,
TOTAL_SALE FLOAT
);


select * from retail_sales;
-- Date Cleaning
SELECT * FROM retail_sales
WHERE 
    transactions_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

--
delete from  retail_sales
WHERE 
    transactions_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

--Data Exploration 

--How many sales we have?
SELECT
	COUNT(*) AS TOTAL_SALE
FROM
	RETAIL_SALES;

--Find the total number of unique customers in the dataset?
SELECT
	COUNT(DISTINCT CUSTOMER_ID) AS TOTLE_CUSTOMER
FROM
	RETAIL_SALES;
--Find all unique product categories available in the dataset?
SELECT
	COUNT(DISTINCT category) AS TOTLE_category
FROM
	RETAIL_SALES;

-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
/*Q.11 Write a SQL query to create different shifts (Morning, Afternoon, Evening)
based on the sale time and calculate the total number of orders and total sales for each shift.*/ 


-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select *from retail_sales
where sale_date ='2022-11-05';

--Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022

SELECT
	*
FROM
	RETAIL_SALES
WHERE
	CATEGORY = 'Clothing'
	AND TO_CHAR(SALE_DATE, 'YYYY-MM') = '2022-11'
	AND QUANTITY >=4;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT
	CATEGORY,
	SUM(TOTAL_SALE) AS TOTLE_SALE
FROM
	RETAIL_SALES
GROUP BY
	CATEGORY;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT
	ROUND(AVG(AGE), 2) AS AVG_AGE
FROM
	RETAIL_SALES
WHERE
	CATEGORY = 'Beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1200.
SELECT
	*
FROM
	RETAIL_SALES
WHERE
	TOTAL_SALE > 1200;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT
	GENDER,
	CATEGORY,
	COUNT(*) AS TOTAL_TRANSACTION
FROM
	RETAIL_SALES
GROUP BY
	GENDER,
	CATEGORY
ORDER BY 1
	
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year


	SELECT 
		YEAR,
		MONTH, 
		AVG_SALE
	FROM ( 
	SELECT  
	EXTRACT(YEAR FROM SALE_DATE) AS YEAR,
	EXTRACT(MONTH FROM SALE_DATE) AS MONTH,
	AVG(TOTAL_SALE) AS AVG_SALE,
	RANK() OVER(PARTITION BY EXTRACT(YEAR FROM SALE_DATE) ORDER BY AVG(TOTAL_SALE)DESC) AS RANK
	FROM RETAIL_SALES
	GROUP BY 1,2
	) AS T1
	WHERE RANK =1

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT
	CUSTOMER_ID,
	SUM(TOTAL_SALE) AS TOTAL_SALES
FROM
	RETAIL_SALES
GROUP BY
	CUSTOMER_ID
ORDER BY
	TOTAL_SALES DESC
LIMIT 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
	*
FROM
	RETAIL_SALES;

SELECT
	CATEGORY,
	COUNT(DISTINCT CUSTOMER_ID) AS COUNT_UNQ_CUSTOMER
FROM
	RETAIL_SALES
GROUP BY 1;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

SELECT * FROM RETAIL_SALES 

SELECT *,
	CASE
	WHEN EXTRACT(HOUR FROM SALE_TIME) < 12 THEN 'MORNING'
	WHEN EXTRACT(HOUR FROM SALE_TIME) BETWEEN 12 AND 17 THEN 'AFTERNOON'
	ELSE 'EVENING'
	END AS SHIFT
	FROM RETAIL_SALES
	
/*Q.11 Write a SQL query to create different shifts (Morning, Afternoon, Evening)
based on the sale time and calculate the total number of orders and total sales for each shift.*/

SELECT
    CASE
        WHEN EXTRACT(HOUR FROM SALE_TIME) < 12 THEN 'MORNING'
        WHEN EXTRACT(HOUR FROM SALE_TIME) BETWEEN 12 AND 17 THEN 'AFTERNOON'
        ELSE 'EVENING'
    END AS SHIFT,
    COUNT(*) AS NUMBER_OF_ORDERS,
	SUM(TOTAL_SALE) AS TOTAL
FROM RETAIL_SALES
GROUP BY SHIFT;

--End of Project


