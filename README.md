# Domino's Pizza SQL Analysis

##Project Overview
This project analyzes Domino's order data using SQL.  
It demonstrates core SQL skills including:
- Aggregations (SUM, COUNT, AVG)
- Joins across multiple tables
- Window functions (RANK, DENSE_RANK)
- Grouping and filtering for insights

## Files in this Repository
- `schema.sql`  -SQL script to create the database tables (`orders`, `order_details`, `pizzas`, `pizza_types`)
- `queries.sql` -SQL queries (Q1–Q15) for analysis
- `README.md`   -Documentation and usage guide
- `dataset.csv` -data available

##How to Run
1. Create the database:
   ```sql
   CREATE DATABASE pizza_pie;
   USE pizza_pie;
Run schema.sql to create tables.
Import your Domino's dataset into the tables (via MySQL Workbench Import Wizard or LOAD DATA INFILE).

Run queries.sql to execute the analysis queries.

# Key Insights from Queries
Q1: Total number of orders placed

Q2: Total revenue generated from pizza sales

Q3: Highest-priced pizzas

Q4: Most common pizza size ordered

Q5: Top 5 most ordered pizza types

Q6: Category-wise total quantity ordered

Q7: Distribution of orders by hour of the day

Q8: Category-wise distribution of pizzas

Q9: Average number of pizzas ordered per day

Q10: Top 3 pizza types by revenue

Q13: Percentage contribution of each pizza category to revenue

Q14: Cumulative revenue generated over time

Q15: Top 3 pizzas by revenue within each category

# Purpose
This project is designed to:

Practice SQL queries on real-world Domino's data

Showcase database design and query writing skills