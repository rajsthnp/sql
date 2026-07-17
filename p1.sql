SELECT 
    *
FROM
    retail_sales;

-- how many sales we have?
SELECT 
    COUNT(*) AS total_sales
FROM
    retail_sales;


-- how many customer we have?
SELECT 
    COUNT(DISTINCT (customer_id))
FROM
    retail_sales;

-- how many category are there?
SELECT DISTINCT
    (category)
FROM
    retail_sales;

-- data analysis
SELECT 
    *
FROM
    retail_sales
WHERE
    sale_date = '2022-11-05';

-- write a sql query to retrieve all transactions where the category is 'clothing'
SELECT 
    *
FROM
    retail_sales
WHERE
    category = 'Clothing'
        AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
        AND QUANTITY > 10;
  
  -- sql query to calculate the total sales for each category
SELECT 
    category,
    SUM(total_sale) AS net_sales,
    COUNT(*) AS total_orders
FROM
    retail_sales
GROUP BY cATEGORY;
  
  -- find the avg age of customers who purchased items from the 'beauty' category
SELECT 
    category, AVG(age)
FROM
    retail_sales
GROUP BY category
HAVING category = 'beauty';
  
  
  -- 5 find all the transactions where the total_sales is greater than 1000
SELECT 
    *
FROM
    retail_sales
WHERE
    total_sale > 1000;
  
  -- 6 write a sql query to find the total number of transaction_id made by each gender in each category
SELECT 
    category, gender, COUNT(*) AS total_trans
FROM
    retail_sales
GROUP BY gender , category
ORDER BY total_trans DESC;
  
  -- 7 calculate the avg sale for each month. find out best selling month in each year
SELECT 
    EXTRACT(YEAR FROM sale_date) AS year,
    EXTRACT(MONTH FROM sale_date) AS month,
    SUM(total_sale) AS total_sale
FROM
    retail_sales
GROUP BY 1 , 2
ORDER BY year , month;
  
  -- write a sql query to find the top 5 customers based on the highest total sales
SELECT 
    customer_id, SUM(total_sale) AS sale
FROM
    retail_sales
GROUP BY customer_id
ORDER BY sale DESC
LIMIT 5;
  
  -- find the number of unique customers who purchased items from each category
SELECT 
    count(distinct(customer_id)),category
FROM
    retail_sales group by 2 ;
  
  
  -- create each shift and number of orders(eg morning <=12,afternoon between 12 &17 ,evening>17)
  select * from retail_sales;
 --  select extract(hour from sale_time) as time,
-- 	case 
-- 		when extratime<=12 then 'morning',
--         when 12<=time<=17 then 'afternoon'
-- 	end as shift
-- 	from retail_sales
  SELECT
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS number_of_orders
FROM retail_sales
GROUP BY shift
ORDER BY
    CASE
        WHEN shift = 'Morning' THEN 1
        WHEN shift = 'Afternoon' THEN 2
        ELSE 3
    END;
  