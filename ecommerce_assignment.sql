-- Sales Data Analysis
-- Objective: Analyze product sales using SQL window functions

CREATE TABLE sales_data (
    productid INT,
    sale_date DATE,
    quantity_sold INT
);

INSERT INTO sales_data VALUES
(1, '2022-01-01', 20),
(2, '2022-01-01', 15),
(1, '2022-01-02', 10),
(2, '2022-01-02', 25),
(1, '2022-01-03', 30),
(2, '2022-01-03', 18),
(1, '2022-01-04', 12),
(2, '2022-01-04', 22);

--Question 1--
WITH ranked_sales AS (
    SELECT productid,
           sale_date,
           quantity_sold,
           RANK() OVER (
               PARTITION BY productid
               ORDER BY sale_date DESC
           ) AS rank
    FROM sales_data
)
SELECT *
FROM ranked_sales
WHERE rank = 1;

--Question 2--
WITH previous_sales AS (
    SELECT productid,
           sale_date,
           quantity_sold,
           LAG(quantity_sold) OVER (
               PARTITION BY productid
               ORDER BY sale_date
           ) AS previous_quantity
    FROM sales_data
)
SELECT *,
       quantity_sold - previous_quantity AS quantity_difference
FROM previous_sales;

--Question 3--
SELECT productid,
       sale_date,
       quantity_sold,

       FIRST_VALUE(quantity_sold) OVER (
           PARTITION BY productid
           ORDER BY sale_date ASC
       ) AS first_quantity,

       FIRST_VALUE(quantity_sold) OVER (
           PARTITION BY productid
           ORDER BY sale_date DESC
       ) AS last_quantity

FROM sales_data;

-- Question 4: Calculate total sales quantity per product

SELECT productid,
       SUM(quantity_sold) AS total_sales_quantity
FROM sales_data
GROUP BY productid;
-- End of sales data analysis