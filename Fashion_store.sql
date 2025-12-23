create database `fashion_sales`;
create table f_sale (
Customer int,
Item_Purchased varchar(25),
Purchase_Amount int,
Date_Purchase date,
Review_Rating int,
Payment_Method varchar(30));


#---SALES
select * from f_sale;
select count(customer) as total_purchase_transactions from f_sale; #---total number of trasactions 

select sum(purchase_amount) as total_sales from f_sale; #---total sales

select avg(purchase_amount) as avg_sales from f_sale; #---avg of total sales 

#---CUSTOMERS
select count(DISTINCT(CUSTOMER)) as unique_customers from f_sale; #---count unique customer ids

with customer_purchases 
as (select customer, 
count(*) as purchase_count from f_sale
group by customer 
)
select round(
(sum(case when purchase_count > 1 then 1 else 0 end)*100)/count(*), 2)
as repeate_purchase_rate_percentage 
from customer_purchases; #----	Repeat purchase rate (customers who purchased > 1 time)

select customer , count(*) as purchase_count 
from f_sale 
group by customer 
order by purchase_count desc
limit 5 ; #---top customers as per the frequency 


SELECT 
  ROUND(SUM(Purchase_Amount) / COUNT(DISTINCT Customer), 2) AS avg_revenue_per_customer
FROM f_sale; #--- avg revenue per customer 

select * from f_sale;

select item_purchased,
count(*) as purchase_count
from f_sale
group by Item_Purchased 
order by purchase_count desc
limit 1; #---best selling item 

select item_purchased , max(purchase_amount) as purchase_total_item_wise from f_sale
group by Item_Purchased
order by purchase_total_item_wise desc
limit 1; #----item geerating highiest revenue

select item_purchased , avg(purchase_amount) as purchase_avg_item_wise from f_sale
group by Item_Purchased
order by purchase_avg_item_wise desc
limit 1; #----item geerating avg revenue

select item_purchased , review_rating 
from f_sale
where Review_Rating > 4 
limit 5;#---products which have 5 star reviews 

select * from f_sale;

select payment_method, count(*) as usage_count
from f_sale 
group by payment_method
order by usage_count desc
limit 1; #----most used payment mode 

select payment_method,
sum(review_rating) as total_rating 
from f_sale
group by Payment_Method
order by total_rating; #----reviews according to payment modes

select * from f_sale;

select round(avg(review_rating),2) as avg_review 
from f_sale;
#----average of review ratings 


select 
round(sum(case when review_rating = 5 then 1 else 0 end)* 100 
/ count(*), 2) as fivestar_rating_percent 
from f_sale;
#---% of purchases with 5-star rating

select 
year(date_purchase) as year,
month(date_purchase)as month,
round(avg(review_rating),2) as avg_reviews
from f_sale 
group by year(Date_Purchase), month(date_purchase)
order by avg_reviews
desc;
#---Rating trend over time (monthly/quarterly)

select * from f_sale;

select max(purchase_amount) as high_purchase_amt, Review_Rating
from f_sale
group by review_rating;



