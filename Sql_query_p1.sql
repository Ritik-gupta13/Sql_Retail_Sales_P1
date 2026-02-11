-- SQL Retail Sales analysis- P!
CREATE DATABASE sql_projecr_p2;

--Create table
DROP Table if exists retail_sales;
CREATE TABLE retail_sales
            (
                transactions_id	INT PRIMARY KEY,
				sale_date DATE,	
				sale_time TIME,
				customer_id	INT,
				gender	VARCHAR(15),
				age	INT,
				category VARCHAR(15),	
				quantiy	INT,
				price_per_unit	FLOAT,
				cogs	FLOAT,
				total_sale FLOAT

);

SELECT COUNT(*) FROM retail_sales;

--- Data Cleaning

select * from retail_sales
Where 
transactions_id is null or sale_date is null or sale_time is null or customer_id is null
or gender is null or age is null or category is null or quantiy is null or price_per_unit is null
or cogs is null or total_sale is null;

DELETE FROM retail_sales
Where
transactions_id is null or sale_date is null or sale_time is null or customer_id is null
or gender is null or age is null or category is null or quantiy is null or price_per_unit is null
or cogs is null or total_sale is null;

-- Data Exploration

--How many sales we have?

select count(*) as total_sale from retail_sales;

--How many unique customers we have?

select count (distinct customer_id) as unique_customer from retail_sales;

---Identify all unique product categories

select Distinct category from retail_sales;

-- Data analysis and business key problems and answers

--Write a SQL query to retrieve all columns for sales made on '2022-11-05:

Select * from retail_sales 
where sale_date='2022-11-05';

--Write a SQL query to retrieve all transactions where the category is 'Clothing' and 
--the quantity sold is more than 4 in the month of Nov-2022

Select * from retail_sales where category='Clothing' and quantiy >=4 
and To_Char(sale_date,'YYYY-MM')='2022-11';

--Write a SQL query to calculate the total sales (total_sale) for each category.:

Select category, sum(total_sale) as net_sale, count(*) as total_orders
from retail_sales
group by 1;

--Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select ROUND(avg(age),2) as avg_age from retail_sales
where category='Beauty';

--Write a SQL query to find all transactions where the total_sale is greater than 1000.:

Select * from retail_sales 
where total_sale > 1000;

--Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

Select category,gender ,count(*) as total_trans from retail_sales
group by category, gender
Order by 1;

--Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

Select
Extract(year from sale_date) as year,
Extract(month from sale_date) as month,
avg(total_sale) as avg_sale
from retail_sales
group by 1,2
order by 1,3 desc;

--**Write a SQL query to find the top 5 customers based on the highest total sales **:

Select 
customer_id, sum(total_sale) as total_sales
from retail_sales
group by 1
order by 2 desc 
limit 5;

--Write a SQL query to find the number of unique customers who purchased items from each category.:

Select Count(Distinct customer_id) as cnt_unique_customers, category 
from retail_sales
group by 2;

--Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
With hourly_sale as 
(
Select *,
CASE
  WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
  WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
  ELSE 'Evening'
END as shift
FROM retail_sales
)
select shift,count(*) as total_orders
from hourly_sale
group by shift;

---End of Ptroject
