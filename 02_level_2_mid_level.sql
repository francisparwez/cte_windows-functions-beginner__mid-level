-- 11. Highest Order Per Customer
-- Return the largest order for each customer.
-- Output:
--     customer_id
--     order_id
--     amount
-- Constraint:
-- Don't use:
--     MAX(amount)
--     GROUP BY customer_id
-- You need to return the entire order row.
-- Hint:
-- Think:
--     ROW_NUMBER()
--     ↓
--     CTE
--     ↓
--     WHERE row_number = 1

USE CTE_WindowFunctions_Practice;

WITH
    ranked_customer AS (
        SELECT c.customer_id, o.order_id, o.amount, ROW_NUMBER() OVER (
                PARTITION BY
                    c.customer_id
                ORDER BY o.amount DESC, o.order_id ASC
            ) AS row_num
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT customer_id, order_id, amount
FROM ranked_customer
WHERE
    row_num = 1

--12 Second Highest Order Per Customer
--Return the second-largest order for every customer.
--For example:
--	Customer 1
--	800 → #1
--	500 → #2 ← return this
--	300 → #3
--Think about:
--	ROW_NUMBER()
--or
--	DENSE_RANK()
--Which one would be safer if duplicate amounts exist?

USE CTE_WindowFunctions_Practice;

WITH
    ranked_customer AS (
        SELECT c.customer_id, o.order_id, o.amount, ROW_NUMBER() OVER (
                PARTITION BY
                    c.customer_id
                ORDER BY o.amount DESC, o.order_id ASC
            ) AS row_num
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT customer_id, order_id, amount
FROM ranked_customer
WHERE
    row_num = 2

-- 13 Customers With Above-Average Orders
-- Find orders whose amount is greater than that customer's average order amount.
-- Example:
-- customer_id | order_id | amount | customer_avg
-- Then return only orders where:
-- amount > customer_avg
-- Recommended structure:
-- CTE
-- ↓
-- Window Function
-- ↓
-- Filter
-- This is a very common analytics pattern.

USE CTE_WindowFunctions_Practice;

WITH
    customer_avg AS (
        SELECT c.customer_id, o.order_id, o.amount, AVG(o.amount) OVER (
                PARTITION BY
                    c.customer_id
            ) AS customer_avg
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
    )
SELECT
    customer_id,
    order_id,
    amount,
    customer_avg
FROM customer_avg
WHERE
    amount > customer_avg

-- 14 Order Difference From Previous Order

-- For every customer, calculate:
--     current order amount
--     -
--     previous order amount
--     Example:
--         800 - 500 = 300
--         300 - 800 = -500
-- Output:
--     customer_id
--     order_id
--     amount
--     previous_amount
--     difference
-- Skills:
--     LAG()
--     calculated columns

USE CTE_WindowFunctions_Practice;

SELECT
    customer_id,
    order_id,
    amount,
    LAG(amount, 1, 0) OVER (
        PARTITION BY
            customer_id
        ORDER BY order_date, order_id
    ) AS previous_amount,
    amount - LAG(amount, 1, 0) OVER (
        PARTITION BY
            customer_id
        ORDER BY order_date, order_id
    ) AS difference
FROM orders
ORDER BY
    customer_id,
    order_date,
    order_id;