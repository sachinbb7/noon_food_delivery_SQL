#1. Top 3 restaurants by cuisine type without using limit
with cte1 as (
SELECT restaurant_id, cuisine, count(*) as total_orders
FROM orders
GROUP BY 1,2 ),

cte2 as (
SELECT *, dense_rank()over(partition by cuisine order by total_orders desc) as rn
FROM cte1)

SELECT  *
FROM cte2
WHERE rn<=3 ;


#2.  Find daily new customer count from the launch date (everyday how many new customers are we acquiring)
with cte1 as (
SELECT customer_code, min(date(placed_at)) as acquired_date
FROM orders
GROUP BY 1 
order by 2 ASC)

SELECT acquired_date, count(customer_code) as acquired_count
FROM cte1
GROUP BY acquired_date
ORDER BY 1 ASC;



#3. Count of all the users who were acquired in Jan 2025 and only placed one order in Jan and did not place any other orders

#METHOD 1 -- using window function
with acquired_jan as (
SELECT customer_code
FROM   (SELECT customer_code, min(date_format(placed_at, "%Y-%m")) as acquired_month
FROM orders
GROUP BY 1) as base_condition
WHERE acquired_month= '2025-01'),

order_counts as (
SELECT * , count(customer_code)over(partition by customer_code) as rn
FROM orders 
WHERE customer_code in (SELECT customer_code FROM acquired_jan))


SELECT *
FROM order_counts
WHERE rn =1 ;

#METHOD 2 --- Using simple group by

with acquired_jan as (
SELECT customer_code
FROM   (SELECT customer_code, min(date_format(placed_at, "%Y-%m")) as acquired_month
FROM orders
GROUP BY 1) as base_condition
WHERE acquired_month= '2025-01')


SELECT customer_code, count(*) as total_orders
FROM orders 
WHERE customer_code in (SELECT customer_code FROM acquired_jan)
GROUP BY 1 having count(*) =1
ORDER BY 1 ASC;


#4.  List all the customers with no orders in the last 7 days from curdate but were acquired one month ago with their first order on promo
#fetching acquisition and last transaction date
with cte1 as (
SELECT  customer_code, min(placed_at) as acquisition_date, max(placed_at) as last_transaction
FROM orders 
GROUP BY 1)

#filtering the customer where the acquisition is through promo code
SELECT a.customer_code, acquisition_date, last_transaction, promo_code_name
FROM cte1 a INNER JOIN orders b ON a.customer_code = b.customer_code AND a.acquisition_date = b.placed_at
WHERE promo_code_name is not null AND 
#filtering if the last transaction was more than 7 days ago and acquisition date is more than a month ago w.r.t curdate()
timestampdiff(month, acquisition_date, curdate()) >1 AND 
datediff(curdate(), last_transaction) > 7
ORDER BY 1 ASC ;



#5. Growth team is planning to create a trigger that will target customers after their every third order with 
# a personalized communication and they asked you to create a query for this

with cte1 as (
SELECT order_id,customer_code, placed_at,row_number()over(partition by customer_code order by placed_at asc)%3 as three_multiples
FROM orders)

SELECT *
FROM cte1 WHERE three_multiples =0
ORDER BY customer_code ASC;


#5. Growth team is planning to create a trigger that will target customers after their every third order with 
# a personalized communication and they asked you to create a query for this

with cte1 as (
SELECT order_id,customer_code, placed_at,row_number()over(partition by customer_code order by placed_at asc) as three_multiples
FROM orders)

SELECT *
FROM cte1 WHERE three_multiples%3 =0 #and date(placed_at) = curdate() #if the marketing team wants to know the 3s multiple placed today to eliminate multiple personalized communications to be sent
ORDER BY customer_code ASC ;


#6. List customers who placed more than one order and all their orders on a promo only
SELECT customer_code, count(promo_code_name) as total_promos, count(*) as total_orders
FROM orders
GROUP BY 1 having count(promo_code_name) = count(*)  AND count(*)  >1 ;


#7. What percentage of customers were organically acquired in Jan 2025 (placed their first order without promo code)
with cte1 as (
SELECT *, row_number()over(partition by customer_code order by placed_at asc) as rn
FROM orders
WHERE month(placed_at) ='1' and YEAR(placed_at)= '2025')

SELECT round(100*COUNT(CASE WHEN promo_code_name is null and rn=1 THEN customer_code end)/count(distinct customer_code),2) as organically_acquired
FROM cte1 



