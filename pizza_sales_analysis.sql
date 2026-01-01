create database Pizza_Analysis;
use Pizza_Analysis;
select * from pizza_sales;
-- pizza sold count
select count(quantity) as pizza_sold from pizza_sales;
-- Total orders
select count(distinct(order_id)) as Total_orders from  pizza_sales;
-- Total Revenue
select round(sum(total_price)) as Total_Revenue from pizza_sales;
-- Average Order Value
select round(sum(total_price)) / count(distinct(order_id)) as AOV from pizza_sales;

-- .Total Pizzas Sold by Pizza Category
select count(quantity) as pizza_sold ,
 pizza_category from pizza_sales
 group by pizza_category;
 
 -- Top 5 Best Sellers by Revenue, Total Quantity, and Total Orders:
 select * from pizza_sales;
select pizza_name , round(sum(total_price)) as Total_Revenue 
from pizza_sales group by pizza_name order by Total_Revenue desc limit 5;
 
select pizza_name , count(quantity) as pizza_sold 
from pizza_sales group by pizza_name order by pizza_sold desc limit 5;

select pizza_name , count(distinct(order_id)) as Total_orders 
from pizza_sales group by pizza_name order by Total_orders desc limit 5; 

-- Bottom 5 Best Sellers by Revenue, Total Quantity, and Total Orders
select pizza_name , round(sum(total_price)) as Total_Revenue 
from pizza_sales group by pizza_name order by Total_Revenue asc limit 5;
 
select pizza_name , count(quantity) as pizza_sold 
from pizza_sales group by pizza_name order by pizza_sold asc limit 5;

select pizza_name , count(distinct(order_id)) as Total_orders 
from pizza_sales group by pizza_name order by Total_orders asc limit 5; 
 
 
 

