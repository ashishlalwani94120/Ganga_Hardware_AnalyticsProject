create database project;
use project;
select * from delivered_orders;
#Q1-Retrieve all delivered orders.
create view delivered_orders as
select * from gangahardware
where delivery_status = "Delivered";

#Q2-Find the average order value per region.

create view average_value as 
select Region,avg(order_value)as
average_value from gangahardware
group by Region;

#Q3-Get the top 5 products by total sales (Order_Value).


create view top5sales as
select product_category,sum(order_value)as
top5sales  from gangahardware
group by product_category
order by top5sales desc
limit 5;

#Q4- Calculate the percentage of cancelled orders.


create view cancelled_order_percentage as
select
(count(case when Delivery_Status = 'Cancelled'  then 1 end) * 100 / count(*))
as cancelled_order_percentage
from gangahardware;




#Q5-Find the number of orders with missing payment status.


create view missing as
 select 
 count(*) as missing
 from gangahardware
 where Payment_Status is null or Payment_Status = '' ;
 

#Q6-Get the maximum and minimum delivery days for Hydraulic Pipes.

create view maxandmin_deliverydays as
select 
max(Delivery_Days) as maximum_deliverydays,
min(Delivery_Days) as minimum_deliverydays
from gangahardware
where Product_Category= 'Hydraulic Pipe'
and Delivery_Status= 'Delivered'
and delivery_days is not null
and delivery_days != '';




#Q7-List all orders where payment method was UPI but payment status is Pending.



create view pending_upi_payment as
select *
from gangahardware 
where payment_status = 'pending'
and payment_method = 'upi' ;



#Q8-Find the total revenue by customer type (Retailer, Wholesaler, Contractor).
select * from totalrevenue;

create view totalrevenue as
SELECT customer_type ,sum(order_value) from gangahardware
group by customer_type ;


#Q9-Identify duplicate orders (same Customer_ID, Product, Order_Date).

create view duplicate_orders as
select customer_id,product_category,ï»¿Order_Date
,count(*) as duplicate_orders 
from gangahardware
group by customer_id, product_category,ï»¿Order_Date
having count(*) > 1;




#Q10-Calculate the return rate (Returned Orders ÷ Total Orders) per product category.

CREATE VIEW RETURNED_ORDERRATE AS
SELECT 
COUNT(CASE WHEN (RETURN_FLAG = 'YES')THEN 1 END ) / COUNT(*)
AS RETURNED_ORDERRATE
FROM GANGAHARDWARE;










