DROP TABLE IF EXISTS RETAIL_SALES;
CREATE TABLE RETAIL_SALES
			(
				transactions_id INT,
				sale_date DATE,
				sale_time TIME,
				customer_id INT,
				gender VARCHAR(15),
				age INT,
				category VARCHAR(15),
				quantiy INT,
				price_per_unit FLOAT,
				cogs FLOAT,
				total_sale FLOAT
			)


-- Check data 
SELECT * FROM retail_sales
LIMIT 10

-- how many sales we have ?
SELECT 
	COUNT(*) 
    FROM retail_sales;
    
-- Data Cleaning

SELECT * FROM retail_sales
WHERE 
quantiy IS NULL
OR
gender IS NULL
OR
age IS NULL
OR
quantiy IS NULL
OR
price_per_unit IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;

-- How many unique customers we have ?

SELECT 
	COUNT(distinct customer_id) 
    FROM retail_sales;

-- How many unique category we have ?

SELECT 
	distinct category 
    FROM retail_sales;

-- data analysis & Business Key Problems & answers

-- 1. Write a SQL query to retrieve all columns for sales made on '2022-11-05:
select * 
from retail_sales
where sale_date = '2022-11-05';

-- 2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
select *
from retail_sales
where
	category = 'Clothing'
	and DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
	and quantiy >= 4;


-- 3. Write a SQL query to calculate the total sales (total_sale) for each category.:
select category,sum(total_sale) as sales_by_catogory , count(quantiy) as total_orders
from retail_sales
group by category;


-- 4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
select round(avg(age), 2) as avgerage_age,category
from retail_sales
where category = 'Beauty'
group by category;

-- 5. Write a SQL query to find all transactions where the total_sale is greater than 1000.:

select *
from retail_sales
where total_sale >= 1000;

-- 6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

select 		
		gender,
		category,
		count(*) as totale_trans
from retail_sales
group by 
		gender,
		category
order by category;

-- 7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

select
	year,
	month,
	avg_sales
from (
	select
		extract(year from sale_date) as year,
		extract(month from sale_date) as month,
		avg(total_sale) as avg_sales,
		rank() over (partition by extract(year from sale_date) order by avg(total_sale) desc) as sales_rank
	from retail_sales
	group by
		year,
		month
) as t1
where sales_rank = 1;

-- 8. Write a SQL query to find the top 5 customers based on the highest total sales :

select customer_id,sum(total_sale) as sale_done
from retail_sales 
group by customer_id
order by sale_done desc 
limit 5;

-- 9. Write a SQL query to find the number of unique customers who purchased items from each category.:

select count(distinct customer_id) as customers,category
from retail_sales 
group by category;

-- 10. Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)

with hourly_sale
as
(
select *,
CASE 
WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
ELSE 'Evening'
END AS SHIFT
from retail_sales
)
select SHIFT,
count(*)as total_orders
from hourly_sale
group by SHIFT






    