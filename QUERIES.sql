
-- Q1) Retrieve the total number of orders placed.
SELECT 
    COUNT(order_id)
FROM
    orders;


-- Q2) Calculate the total revenue generated from pizza sales.
SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price),
            3) AS total_revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id;

-- Q3) Identify the highest-priced pizza.
SELECT 
    price, pizza_id AS pizza_name
FROM
    pizzas
ORDER BY price DESC
LIMIT 3;


-- Q4) Identify the most common pizza size ordered.
SELECT 
    pizzas.size, COUNT(order_details.order_details_id)
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY COUNT(order_details.order_details_id) DESC;


-- Q5) List the top 5 most ordered pizza types along with their quantities.
SELECT 
    pizza_types.name, SUM(order_details.quantity)
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY SUM(order_details.quantity) DESC
LIMIT 5;


-- Q6) Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT 
    pizza_types.category, SUM(order_details.quantity)
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.category;

-- Q7) Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(time) AS time_of_day, COUNT(order_id)
FROM
    orders
GROUP BY HOUR(time)
ORDER BY HOUR(time) ASC;


-- Q8) Join relevant tables to find the category-wise distribution of pizzas.
SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;


-- Q9) Group the orders by date and calculate the average number of pizzas ordered per day.
select avg(data1) from (
select orders.date , sum(order_details.quantity) as data1 from orders join order_details on orders.order_id=order_details.order_id group by orders.date) as data;


-- Q10) Determine the top 3 most ordered pizza types based on revenue.
SELECT 
    name, SUM(order_details.quantity * price)
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY name
ORDER BY SUM(order_details.quantity * price) DESC
LIMIT 3;


-- Q13) Calculate the percentage contribution of each pizza type to total revenue.
-- need to create function 
-- DELIMITER $$
-- CREATE FUNCTION summ()
-- RETURNS FLOAT
-- DETERMINISTIC
-- BEGIN
--     DECLARE total FLOAT;

--     SELECT SUM(order_details.quantity * pizzas.price)
--     INTO total
--     FROM pizza_types
--     JOIN pizzas 
--         ON pizza_types.pizza_type_id = pizzas.pizza_type_id
--     JOIN order_details 
--         ON pizzas.pizza_id = order_details.pizza_id;

--     RETURN total;
-- END$$

select qry1.category, round((data2/summ())*100,1) as percentage_contri from(
     SELECT 
    category, SUM(order_details.quantity * price) as data2
     FROM
    pizza_types
	JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
	JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
    GROUP BY category
 )as qry1 group by qry1.category  ;


-- Q14) Analyze the cumulative revenue generated over time.
select monthly,sum(revennue) over (order by monthly) from
(SELECT 
    MONTH(orders.date) as monthly ,
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS revennue
FROM
    orders
        JOIN
    order_details ON orders.order_id = order_details.order_id
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id
GROUP BY MONTH(orders.date)) as qr12;
-- Q15) Determine the top 3 most ordered pizza types based on revenue for each pizza category.
select names ,category, ranks ,total
from (
select name as names,pizza_types.category as category,sum(order_details.quantity*pizzas.price)as total, dense_rank() over (partition by pizza_types.category order by sum(order_details.quantity*pizzas.price) desc ) as ranks  
from pizza_types 
join pizzas 
on pizzas.pizza_type_id=pizza_types.pizza_type_id
 join order_details on order_details.pizza_id=pizzas.pizza_id 
 group by name,pizza_types.category) as qry2 
 where ranks<=3 ;











































